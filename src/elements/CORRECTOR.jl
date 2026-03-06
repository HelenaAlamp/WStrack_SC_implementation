export CORRECTOR
# Modified based on AT function. Ref[Terebilo, Andrei. "Accelerator modeling with MATLAB accelerator toolbox." PACS2001 (2001)].

struct CORRECTOR <: BeamElement
    exact::Bool
    len::Float64
    xkick::Float64
    ykick::Float64
end


function corrector6!(
    coords_in::CuDeviceVector{SVector{6,Float64},1},
    nmp::Int,
    c::CORRECTOR)
    
    tid = threadIdx().x
    bid = blockIdx().x
    block_size = blockDim().x
    gid = tid + (bid - 1) * block_size

    if gid <= nmp
        x, px, y, py, z, δ = coords_in[gid]
        L  = c.len
        kx = c.xkick
        ky = c.ykick

        if c.exact
            p_norm = 1.0 / (1.0 + δ)
            NormL  = L * p_norm

            z += NormL * p_norm * (kx^2 / 3 + ky^2 / 3 + px^2 + py^2 + px * kx + py * ky) / 2

            x  += NormL * (px + kx / 2)
            px += kx
            y  += NormL * (py + ky / 2)
            py += ky
        else
            # Thin-lens corrector
            px += kx
            py += ky
        end

        coords_in[gid] = SVector(x, px, y, py, z, δ)
    end

    return nothing
end

function interact!(beam::BeamGPU{T}, cor::CORRECTOR) where {T}
    nmp = beam.nmp
    nb = ceil(Int, nmp / GLOBAL_BLOCK_SIZE)

    @cuda threads=GLOBAL_BLOCK_SIZE blocks=nb corrector6!(beam.coords, nmp, cor)

    return nothing
end


# CPU version (host loop over particles)
function corrector6_cpu!(
    coords::Vector{SVector{6,Float64}},
    nmp::Int,
    c::CORRECTOR)

    for i in 1:nmp
        x, px, y, py, z, δ = coords[i]
        L  = c.len
        kx = c.xkick
        ky = c.ykick

        if c.exact
            p_norm = 1.0 / (1.0 + δ)
            NormL  = L * p_norm

            z += NormL * p_norm * (
                    kx^2 / 3 + ky^2 / 3 +
                    px^2 + py^2 +
                    px * kx + py * ky) / 2

            x  += NormL * (px + kx / 2)
            px += kx
            y  += NormL * (py + ky / 2)
            py += ky
        else
            # Thin-lens corrector
            px += kx
            py += ky
        end

        coords[i] = SVector(x, px, y, py, z, δ)
    end

    return nothing
end

function interact!(beam::Beam{T}, cor::CORRECTOR) where {T}
    corrector6_cpu!(beam.coords, beam.nmp, cor)
    return nothing
end
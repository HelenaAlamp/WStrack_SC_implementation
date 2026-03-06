# DRIFT map
export DRIFT
struct DRIFT <: BeamElement
    exact::Bool
    len::Float64
end

export drift6!
function drift6!(coords_in::CuDeviceVector{SVector{6, Float64}, 1}, nmp::Int, dr::DRIFT, len::Float64, beti::Float64)
    tid = threadIdx().x
    bid = blockIdx().x
    block_size = blockDim().x
    gid = tid + (bid - 1) * block_size

    if gid <= nmp
        x, px, y, py, z, δ = coords_in[gid]

        if dr.exact
            denom = 1.0 + 2.0*δ*beti + δ^2 - px^2 - py^2

            if denom <= 0.0
                coords_in[gid] = SVector(NaN, NaN, NaN, NaN, NaN, NaN)
            else
                NormL = len / sqrt(denom)
                z += NormL * (beti + δ) - len*beti
                
                x += NormL * px
                y += NormL * py

                coords_in[gid] = SVector(x, px, y, py, z, δ)
            end

        else
            NormL = len / (1.0 + δ)
            z += NormL * (px^2 + py^2) / (2.0*(1.0+δ))
            
            x += NormL * px
            y += NormL * py

        end
        coords_in[gid] = SVector(x, px, y, py, z, δ)
    end
    return nothing
end


function interact!(beam::BeamGPU{T}, drift::DRIFT) where {T}
    if drift.exact
        beti = 1.0 / beam.beta
    else
        beti = 1.0
    end

    nmp = beam.nmp
    nb = ceil(Int, nmp / GLOBAL_BLOCK_SIZE)
    @cuda threads=GLOBAL_BLOCK_SIZE blocks=nb drift6!(beam.coords, nmp, drift, drift.len, beti)
    return nothing
end




# CPU version
function drift6_cpu!(coords_in::Vector{SVector{6,Float64}}, 
                    nmp::Int, dr::DRIFT, len::Float64, beti::Float64)
    
    for i in 1:nmp
        x, px, y, py, z, δ = coords_in[i]

        if dr.exact
            denom = 1.0 + 2.0*δ*beti + δ^2 - px^2 - py^2

            if denom <= 0.0
                coords_in[i] = SVector(NaN, NaN, NaN, NaN, NaN, NaN)
            else
                NormL = len / sqrt(denom)
                z += NormL * (beti + δ) - len*beti
                x += NormL * px
                y += NormL * py

                coords_in[i] = SVector(x, px, y, py, z, δ)
            end
        else
            NormL = len / (1.0 + δ)
            z += NormL * (px^2 + py^2) / (2.0*(1.0+δ))
            x += NormL * px
            y += NormL * py

        end
        coords_in[i] = SVector(x, px, y, py, z, δ)
    end
    
    return nothing
end


function interact!(beam::Beam{T}, drift::DRIFT) where {T}
    if drift.exact
        beti = 1.0 / beam.beta
    else
        beti = 1.0
    end
    drift6_cpu!(beam.coords, beam.nmp, drift, drift.len, beti)
    return nothing
end

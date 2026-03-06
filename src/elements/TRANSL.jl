export TRANSLATION
struct TRANSLATION <: BeamElement
    dx::Float64
    dy::Float64
    ds::Float64
end

# convenience constructors with defaults for dy and ds
TRANSLATION(dx::Float64) = TRANSLATION(dx, 0.0, 0.0)
TRANSLATION(dx::Float64, dy::Float64) = TRANSLATION(dx, dy, 0.0)


function translation6!(
    coords_in::CuDeviceVector{SVector{6, Float64}, 1},
    nmp::Int64,
    dx::Float64,
    dy::Float64,
    ds::Float64,
    beta::Float64,
    use_exact_beti::Int32
    #,lost_flags::CuDeviceVector{Int32,1}
    )
    
    tid = threadIdx().x
    bid = blockIdx().x
    bdim = blockDim().x
    gid = Int(tid + (bid - 1) * bdim)

    if gid <= nmp
        x, px, y, py, z, δ = coords_in[gid]

        # compute pz and apply translation map
        if use_exact_beti == 1

            pz = sqrt(1.0 + 2.0 * δ / beta + δ*δ - px*px - py*py)
            x -= dx + ds * px / pz
            y -= dy + ds * py / pz
            z += ds * (1.0 / beta + δ) / pz

        else
            pz = sqrt(1.0 + 2.0 * δ + δ*δ - px*px - py*py)
            x -= dx + ds * px / pz
            y -= dy + ds * py / pz
            z += ds * (1.0 + δ) / pz
        end

        coords_in[gid] = SVector(x, px, y, py, z, δ)
    end

    return nothing
end

# Host wrapper to launch the kernel. Use this to replace your CPU `pass!` call.
# BeamGPU is expected to expose:
# - coords :: CuDeviceVector{SVector{6,Float64},1}
# - lost_flag :: CuDeviceVector{Int32,1}
# - nmp :: Int (number of macroparticles)
# - beta :: Float64
#
# If your BeamGPU struct uses different names/types adjust accordingly.
function interact!(beam::BeamGPU{Float64}, elem::TRANSLATION; use_exact_beti::Bool = true)
    nmp = beam.nmp
    #lost_d = beam.lost_flag
    nb = ceil(Int, nmp / GLOBAL_BLOCK_SIZE)
    use_flag = use_exact_beti ? Int32(1) : Int32(0)

    @cuda threads=GLOBAL_BLOCK_SIZE blocks=nb translation6!(
        beam.coords,
        nmp,
        elem.dx,
        elem.dy,
        elem.ds,
        beam.beta,
        use_flag
        #,lost_d
    )

    return nothing
end




# CPU version
function translation6_cpu!(
    coords::Vector{SVector{6, Float64}},
    nmp::Int,
    dx::Float64,
    dy::Float64,
    ds::Float64,
    beta::Float64,
    use_exact_beti::Bool)

    @inbounds for gid in 1:nmp
        x, px, y, py, z, δ = coords[gid]

        if use_exact_beti
            pz = sqrt(1.0 + 2.0 * δ / beta + δ*δ - px*px - py*py)
            x -= dx + ds * px / pz
            y -= dy + ds * py / pz
            z += ds * (1.0 / beta + δ) / pz
        else
            pz = sqrt(1.0 + 2.0 * δ + δ*δ - px*px - py*py)
            x -= dx + ds * px / pz
            y -= dy + ds * py / pz
            z += ds * (1.0 + δ) / pz
        end

        coords[gid] = SVector(x, px, y, py, z, δ)
    end

    return nothing
end

function interact!(beam::Beam{Float64}, elem::TRANSLATION; use_exact_beti::Bool = true)
    translation6_cpu!(beam.coords, beam.nmp, elem.dx, elem.dy, elem.ds, beam.beta, use_exact_beti)
    return nothing
end

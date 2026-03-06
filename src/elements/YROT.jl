export YROTATION
struct YROTATION <: BeamElement
    angle::Float64
end


function yrotation6!(
    coords_in::CuDeviceVector{SVector{6, Float64}, 1},
    nmp::Int64,
    angle::Float64,
    beta::Float64,
    use_exact_beti::Int32
    #,lost_flags::CuDeviceVector{Int32,1}
)
    tid = threadIdx().x
    bid = blockIdx().x
    bdim = blockDim().x
    gid = Int(tid + (bid - 1) * bdim)

    if gid <= nmp
        x, px, y, py, t, pt = coords_in[gid]

        # precompute rotation constants
        if angle == 0.0
            return nothing
        end

        angle = -angle
        ca = cos(angle)
        sa = sin(angle)
        ta = tan(angle)

        β = (use_exact_beti == 1) ? beta : 1.0

        pz = sqrt(1.0 + 2.0 * pt / β + pt*pt - px*px - py*py)
        ptt = 1.0 - ta * px / pz

        x_new =  x / (ca * ptt)
        px_new = ca * px + sa * pz
        y_new =  y + ta * x * py / (pz * ptt)
        t_new =  t + ta * x * (1.0/β + pt) / (pz * ptt)

        coords_in[gid] = SVector(x_new, px_new, y_new, py, t_new, pt)

    end

    return nothing
end


function interact!(beam::BeamGPU{Float64}, elem::YROTATION; use_exact_beti::Bool = true)
    #lost_d   = beam.lost_flag
    use_flag = use_exact_beti ? Int32(1) : Int32(0)
    nmp = beam.nmp
    nb = ceil(Int, nmp / GLOBAL_BLOCK_SIZE)

    @cuda threads=GLOBAL_BLOCK_SIZE blocks=nb yrotation6!(
        beam.coords,
        nmp,
        elem.angle,
        beam.beta,
        use_flag
        #,lost_d
        )

    return nothing
end


function maxorder_from_polyB(PolynomB::NTuple{4,Float64})::Int32
    if PolynomB[4] != 0.0
        return Int32(3)
    elseif PolynomB[3] != 0.0
        return Int32(2)
    elseif PolynomB[2] != 0.0
        return Int32(1)
    else
        return Int32(0)
    end
end

function is_particle_valid_sext(dp1::Float64, px::Float64, py::Float64)::Bool
    # dp1^2 - px^2 - py^2 >= 0
    arg = dp1*dp1 - px*px - py*py
    return arg >= 0.0
end


export drift6_beti_new_sext
function drift6_beti_new_sext(x, px, y, py, ct, δ, L::Float64, beti::Float64)
    denom = 1.0 + 2.0*δ*beti + δ*δ - px*px - py*py
    if denom <= 0.0
        return NaN, NaN, NaN, NaN, NaN, NaN
    end

    NormL = L / sqrt(denom)
    ct += NormL * (beti + δ) - L*beti
    x  += NormL * px
    y  += NormL * py
    return x, px, y, py, ct, δ
end


# Simplified sextkick following AT reference structure
function sextkick_device(x, px, y, py, ct, δ,
                                 A::NTuple{4,Float64},
                                 B::NTuple{4,Float64},
                                 L::Float64, max_order::Int)
    
    # Horner's method for multipole evaluation
    ReSum = @inbounds B[max_order + 1]
    ImSum = @inbounds A[max_order + 1]
    ReSumTemp = 0.0

    @inbounds for i in max_order-1:-1:0
        ReSumTemp = ReSum * x - ImSum * y + B[i+1]
        ImSum = ImSum * x + ReSum * y + A[i+1]
        ReSum = ReSumTemp
    end

    # Apply kicks
    px = px - L * ReSum
    py = py + L * ImSum
    return x, px, y, py, ct, δ
end

# Simplified sextkickrad following same structure
function sextkickrad_device(x, px, y, py, ct, δ,
                                    A::NTuple{4,Float64},
                                    B::NTuple{4,Float64},
                                    L::Float64,
                                    E0::Float64, max_order::Int, beti::Float64)
    
    # Horner's method for multipole evaluation
    ReSum = @inbounds B[max_order + 1]
    ImSum = @inbounds A[max_order + 1]
    ReSumTemp = 0.0

    @inbounds for i in max_order-1:-1:0
        ReSumTemp = ReSum * x - ImSum * y + B[i+1]
        ImSum = ImSum * x + ReSum * y + A[i+1]
        ReSum = ReSumTemp
    end

    # Radiation damping
    CRAD = CGAMMA * (E0^3) / (2.0*pi*1e27)

    p_norm = 1.0 / (beti + δ)
    xpr = px * p_norm
    ypr = py * p_norm

    B2P = ReSum*ReSum + ImSum*ImSum

    δ = δ - CRAD * (beti + δ)^2 * B2P * (1.0 + (xpr*xpr + ypr*ypr)/2.0) * L

    # Update momenta after energy loss
    p_norm2 = 1.0 / (beti + δ)
    px = xpr / p_norm2
    py = ypr / p_norm2

    # Apply kicks
    px = px - L * ReSum
    py = py + L * ImSum
    return x, px, y, py, ct, δ
end



export KSEXT
struct KSEXT <: BeamElement
    len::Float64
    k2::Float64
    PolynomB::NTuple{4,Float64}
    PolynomA::NTuple{4,Float64}
    max_order::Int32
    num_int_steps::Int32
    rad::Int32
    E0::Float64
    kickx::Float64   # KickAngle[1]
    kicky::Float64   # KickAngle[2]
end

"""
Constructor notes:
- If PolynomB is all zeros, we inject k2/2 into B[3] (like in CPU path).
- Otherwise we assume PolynomB is already in the multipole convention you want.
"""
function KSEXT(len::Float64, k2::Float64;
               PolynomB::NTuple{4,Float64}=(0.0,0.0,0.0,0.0),
               PolynomA::NTuple{4,Float64}=(0.0,0.0,0.0,0.0),
               num_int_steps::Integer=10, #same Jutrack default
               rad::Integer=0,
               E0::Float64=0.0,
               kickx::Float64=0.0,
               kicky::Float64=0.0)

    # Inject k2 if PolynomB is fully zero (matches your pass! behavior)
    B_eff = if (PolynomB[1]==0.0 && PolynomB[2]==0.0 && PolynomB[3]==0.0 && PolynomB[4]==0.0)
        (0.0, 0.0, k2/2.0, 0.0)
    else
        PolynomB
    end

    mo = maxorder_from_polyB(B_eff)

    return KSEXT(len, k2, B_eff, PolynomA,
                mo, Int32(num_int_steps), 
                Int32(rad), E0,
                kickx, kicky)
end

# ------------------------------------------------------------
# Kernel: symplectic sextupole pass (Yoshida 4th order like your CPU)
# coords: SVector(x, px, y, py, ct, δ)
# ------------------------------------------------------------

export ksext_symplectic_pass6!
function ksext_symplectic_pass6!(coords::CuDeviceVector{SVector{6,Float64},1},
                                 nmp::Int, beti::Float64, ele::KSEXT,
                                 A::NTuple{4,Float64},
                                 B::NTuple{4,Float64},
                                 lost_flags::CuDeviceVector{Int32,1})

    tid = threadIdx().x
    bid = blockIdx().x
    gid = tid + (bid - 1) * blockDim().x

    if gid > nmp
        return nothing
    end

    # Skip if already lost
    if @inbounds lost_flags[gid] != 0
        return nothing
    end

    le = ele.len

    # Yoshida-like constants
    DRIFT1 = 0.6756035959798286638
    DRIFT2 = -0.1756035959798286639
    KICK1  = 1.351207191959657328
    KICK2  = -1.702414383919314656

    SL = le / Float64(ele.num_int_steps)
    L1 = SL * DRIFT1
    L2 = SL * DRIFT2
    K1 = SL * KICK1
    K2 = SL * KICK2


    #=if le > 0 #kickangle is 0.0
        B[1] -= sin(KickAngle[1])/le
        A[1] += sin(KickAngle[2])/le
    end=#


    x, px, y, py, ct, δ = @inbounds coords[gid]

    invle = (le == 0.0) ? 0.0 : (1.0 / le)
    B_mod = (B[1] - sin(ele.kickx) * invle, B[2], B[3], B[4])
    A_mod = (A[1] + sin(ele.kicky) * invle, A[2], A[3], A[4])

    maxo = Int(ele.max_order)
    nstp = Int(ele.num_int_steps)

    @inbounds for m in 1:nstp
        #dp1 = beti + δ
        #if !is_particle_valid_sext(dp1, px, py)
        #    lost_flags[gid] = Int32(1)
        #    break
        #end

        # drift + kick sequence
        x,px,y,py,ct,δ = drift6_beti_new_sext(x,px,y,py,ct,δ, L1, beti)
        if ele.rad == 0
            x,px,y,py,ct,δ = sextkick_device(x,px,y,py,ct,δ, A_mod, B_mod, K1, maxo)
        else
            x,px,y,py,ct,δ = sextkickrad_device(x,px,y,py,ct,δ, A_mod, B_mod, K1, ele.E0, maxo, beti)
        end


        x,px,y,py,ct,δ = drift6_beti_new_sext(x,px,y,py,ct,δ, L2, beti)
        if ele.rad == 0
            x,px,y,py,ct,δ = sextkick_device(x,px,y,py,ct,δ, A_mod, B_mod, K2, maxo)
        else
            x,px,y,py,ct,δ = sextkickrad_device(x,px,y,py,ct,δ, A_mod, B_mod, K2, ele.E0, maxo, beti)
        end


        x,px,y,py,ct,δ = drift6_beti_new_sext(x,px,y,py,ct,δ, L2, beti)
        if ele.rad == 0
            x,px,y,py,ct,δ = sextkick_device(x,px,y,py,ct,δ, A_mod, B_mod, K1, maxo)
        else
            x,px,y,py,ct,δ = sextkickrad_device(x,px,y,py,ct,δ, A_mod, B_mod, K1, ele.E0, maxo, beti)
        end


        x,px,y,py,ct,δ = drift6_beti_new_sext(x,px,y,py,ct,δ, L1, beti)
    end

    # check final validity
    #=if @inbounds lost_flags[gid] == 0
        dp1 = beti + δ
        if !is_particle_valid_sext(dp1, px, py)
            lost_flags[gid] = Int32(1)
        end
    end=#

    #=if le > 0 #kickangle is 0.0
        B[1] += sin(KickAngle[1])/le
        A[1] -= sin(KickAngle[2])/le
    end=#

    coords[gid] = SVector(x, px, y, py, ct, δ)

    return nothing
end

function interact!(beam::BeamGPU{Float64}, s::KSEXT)
    #no condition beta, may can add it later
    beti = 1.0 / beam.beta
    nmp = beam.nmp
    nb = ceil(Int, nmp / GLOBAL_BLOCK_SIZE)
    @cuda threads=GLOBAL_BLOCK_SIZE blocks=nb ksext_symplectic_pass6!(beam.coords, nmp, beti, s, s.PolynomA, s.PolynomB, beam.lost)
    return nothing
end





# CPU version (host loop; no lost_flags tracking on Beam)
function ksext_symplectic_pass6_cpu!(coords::Vector{SVector{6,Float64}},
                                     nmp::Int, beti::Float64, ele::KSEXT,
                                     A::NTuple{4,Float64},
                                     B::NTuple{4,Float64})

    le = ele.len

    DRIFT1 = 0.6756035959798286638
    DRIFT2 = -0.1756035959798286639
    KICK1  = 1.351207191959657328
    KICK2  = -1.702414383919314656

    SL = le / Float64(ele.num_int_steps)
    L1 = SL * DRIFT1
    L2 = SL * DRIFT2
    K1 = SL * KICK1
    K2 = SL * KICK2

    invle = (le == 0.0) ? 0.0 : (1.0 / le)
    B_mod = (B[1] - sin(ele.kickx) * invle, B[2], B[3], B[4])
    A_mod = (A[1] + sin(ele.kicky) * invle, A[2], A[3], A[4])

    maxo = Int(ele.max_order)
    nstp = Int(ele.num_int_steps)

    @inbounds for i in 1:nmp
        x, px, y, py, ct, δ = coords[i]

        for _ in 1:nstp
            dp1 = beti + δ
            if !is_particle_valid_sext(dp1, px, py)
                coords[i] = SVector(fill(NaN, 6)...)
                break
            end

            x,px,y,py,ct,δ = drift6_beti_new_sext(x,px,y,py,ct,δ, L1, beti)
            if ele.rad == 0
                x,px,y,py,ct,δ = sextkick_device(x,px,y,py,ct,δ, A_mod, B_mod, K1, maxo)
            else
                x,px,y,py,ct,δ = sextkickrad_device(x,px,y,py,ct,δ, A_mod, B_mod, K1, ele.E0, maxo, beti)
            end

            x,px,y,py,ct,δ = drift6_beti_new_sext(x,px,y,py,ct,δ, L2, beti)
            if ele.rad == 0
                x,px,y,py,ct,δ = sextkick_device(x,px,y,py,ct,δ, A_mod, B_mod, K2, maxo)
            else
                x,px,y,py,ct,δ = sextkickrad_device(x,px,y,py,ct,δ, A_mod, B_mod, K2, ele.E0, maxo, beti)
            end

            x,px,y,py,ct,δ = drift6_beti_new_sext(x,px,y,py,ct,δ, L2, beti)
            if ele.rad == 0
                x,px,y,py,ct,δ = sextkick_device(x,px,y,py,ct,δ, A_mod, B_mod, K1, maxo)
            else
                x,px,y,py,ct,δ = sextkickrad_device(x,px,y,py,ct,δ, A_mod, B_mod, K1, ele.E0, maxo, beti)
            end

            x,px,y,py,ct,δ = drift6_beti_new_sext(x,px,y,py,ct,δ, L1, beti)
        end

        # final validity check
        dp1 = beti + δ
        if !is_particle_valid_sext(dp1, px, py)
            coords[i] = SVector(fill(NaN, 6)...)
        else
            coords[i] = SVector(x, px, y, py, ct, δ)
        end
    end

    return nothing
end

function interact!(beam::Beam{Float64}, s::KSEXT)
    beti = 1.0 / beam.beta
    nmp = beam.nmp
    coords_h = beam.coords
    ksext_symplectic_pass6_cpu!(coords_h, nmp, beti, s, s.PolynomA, s.PolynomB)
    return nothing
end



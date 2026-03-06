
export KQUAD
struct KQUAD <: BeamElement
    exact::Bool
    len::Float64
    k1::Float64
    PolynomB::NTuple{4,Float64}  #In JuTrack, invertend: A, B
    PolynomA::NTuple{4,Float64}
    mo::Int
    num_int_steps::Int
    rad::Int
    E0::Float64
    kickx::Float64   # KickAngle[1]
    kicky::Float64   # KickAngle[2]
end


function KQUAD(exact::Bool, len::Float64, k1::Float64;
               PolynomB::NTuple{4,Float64}=(0.0,0.0,0.0,0.0),
               PolynomA::NTuple{4,Float64}=(0.0,0.0,0.0,0.0),
               mo::Integer=0,
               num_int_steps::Integer=10, #same Jutrack default
               rad::Integer=0,
               E0::Float64=0.0,
               kickx::Float64=0.0,
               kicky::Float64=0.0)

    # Legacy-compatible rule:
    # if k1 is provided and PolynomB[2] is empty, inject k1 into quadrupole slot.
    B_eff = if (k1 != 0.0 && PolynomB[2] == 0.0)
        (PolynomB[1], k1, PolynomB[3], PolynomB[4])
    else
        PolynomB
    end

    mo = maxorder_from_polyB(B_eff)

    return KQUAD(exact, len, k1, B_eff, PolynomA,
                mo, Int(num_int_steps), 
                Int(rad), E0,
                kickx, kicky)
end



export KSEXT
struct KSEXT <: BeamElement
    exact::Bool
    len::Float64
    k2::Float64
    PolynomB::NTuple{4,Float64}
    PolynomA::NTuple{4,Float64}
    mo::Int
    num_int_steps::Int
    rad::Int
    E0::Float64
    kickx::Float64   # KickAngle[1]
    kicky::Float64   # KickAngle[2]
end

function KSEXT(exact::Bool,len::Float64, k2::Float64;
               PolynomB::NTuple{4,Float64}=(0.0,0.0,0.0,0.0),
               PolynomA::NTuple{4,Float64}=(0.0,0.0,0.0,0.0),
               mo::Integer=0,
               num_int_steps::Integer=10, #same Jutrack default
               rad::Integer=0,
               E0::Float64=0.0,
               kickx::Float64=0.0,
               kicky::Float64=0.0)

    # Legacy-compatible rule:
    # if k2 is provided and PolynomB[3] is empty, inject k2 into sextupole slot.
    B_eff = if (k2 != 0.0 && PolynomB[3] == 0.0)
        (PolynomB[1], PolynomB[2], k2, PolynomB[4])
    else
        PolynomB
    end

    mo = maxorder_from_polyB(B_eff)

    return KSEXT(exact, len, k2, B_eff, PolynomA,
                mo, Int(num_int_steps), 
                Int(rad), E0,
                kickx, kicky)
end



function StrB2perp(bx::Float64, by::Float64, x::Float64, xpr::Float64, y::Float64, ypr::Float64)
    return bx*bx + by*by + (bx*xpr - by*ypr)^2
end

function strthinkickrad!(x, px, y, py, z, δ, A::NTuple{4,Float64}, B::NTuple{4,Float64}, 
                            L::Float64, E0::Float64, max_order::Int, rad_const::Float64)
    # Modified based on AT function. Ref[Terebilo, Andrei. "Accelerator modeling with MATLAB accelerator toolbox." PACS2001 (2001)].
    ReSum = B[max_order + 1]
    ImSum = A[max_order + 1]
    ReSumTemp = 0.0

    for i = max_order:-1:1
        ReSumTemp = ReSum * x - ImSum * y + B[i]
        ImSum = ImSum * x + ReSum * y + A[i]
        ReSum = ReSumTemp
    end

    # angles for momentum
    p_norm = 1.0 / (1.0 + δ)
    x0 = x
    xpr = px * p_norm
    y0 = y
    ypr = py * p_norm

    B2P = StrB2perp(ImSum, ReSum , x0 , xpr, y0 ,ypr)
    factor = L / (p_norm)^2 / sqrt(1.0 - xpr^2 - ypr^2)

    dp_0 = δ
    δ -= rad_const * B2P * factor

    # momentums after losing energy
    p_norm = 1.0 / (1.0 + δ)

    px = xpr / p_norm
    py = ypr / p_norm

    px -= L * ReSum
    py += L * ImSum

    return x, px, y, py, z, δ
end

function strthinkick!(x, px, y, py, z, δ, A::NTuple{4,Float64}, B::NTuple{4,Float64}, L::Float64, max_order::Int)
    # Modified based on AT function. Ref[Terebilo, Andrei. "Accelerator modeling with MATLAB accelerator toolbox." PACS2001 (2001)].

    ReSum = B[max_order + 1]
    ImSum = A[max_order + 1]
    ReSumTemp = 0.0

    for i in max_order-1: -1: 0
        ReSumTemp = ReSum * x - ImSum * y + B[i+1]
        ImSum = ImSum * x + ReSum * y + A[i+1]
        ReSum = ReSumTemp
    end

    px -= L * ReSum
    py += L * ImSum
    return x, px, y, py, z, δ
end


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

function StrMPoleSymplectic4Pass!(x, px, y, py, z, δ, le::Float64, beti::Float64,  A::NTuple{4,Float64}, B::NTuple{4,Float64}, 
                                    max_order::Int, num_int_step::Int, 
                                    num_particles::Int)
                                    # Modified based on AT function. Ref[Terebilo, Andrei. "Accelerator modeling with MATLAB accelerator toolbox." PACS2001 (2001)].

    DRIFT1  =  0.6756035959798286638
    DRIFT2 = -0.1756035959798286639
    KICK1 = 1.351207191959657328
    KICK2 = -1.702414383919314656

    SL = le/num_int_step
    L1 = SL*DRIFT1
    L2 = SL*DRIFT2
    K1 = SL*KICK1
    K2 = SL*KICK2

    #if le > 0
    #    B[1] -= sin(KickAngle[1])/le
    #    A[1] += sin(KickAngle[2])/le
    #end


    for m in 1:num_int_step
        x, px, y, py, z, δ = drift6_beti_new_sext(x, px, y, py, z, δ, L1, beti)
        x, px, y, py, z, δ = strthinkick!(x, px, y, py, z, δ, A, B, K1, max_order) 
        x, px, y, py, z, δ = drift6_beti_new_sext(x, px, y, py, z, δ, L2, beti)
        x, px, y, py, z, δ = strthinkick!(x, px, y, py, z, δ, A, B, K2, max_order)
        x, px, y, py, z, δ = drift6_beti_new_sext(x, px, y, py, z, δ, L2, beti)
        x, px, y, py, z, δ = strthinkick!(x, px, y, py, z, δ, A, B, K1, max_order)
        x, px, y, py, z, δ = drift6_beti_new_sext(x, px, y, py, z, δ, L1, beti)
    end
        

    #if le > 0
    #    B[1] += sin(KickAngle[1]) / le
    #    A[1] -= sin(KickAngle[2]) / le
    #end

    return x, px, y, py, z, δ
end

function StrMPoleSymplectic4RadPass!(x, px, y, py, z, δ, le::Float64, beti::Float64,  A::NTuple{4,Float64}, B::NTuple{4,Float64}, 
                                    max_order::Int, num_int_step::Int, 
                                    num_particles::Int, rad_const::Float64, E0::Float64)
    # Modified based on AT function. Ref[Terebilo, Andrei. "Accelerator modeling with MATLAB accelerator toolbox." PACS2001 (2001)].

    DRIFT1  =  0.6756035959798286638
    DRIFT2 = -0.1756035959798286639
    KICK1 = 1.351207191959657328
    KICK2 = -1.702414383919314656

    SL = le/num_int_step
    L1 = SL*DRIFT1
    L2 = SL*DRIFT2
    K1 = SL*KICK1
    K2 = SL*KICK2

    #if le > 0
    #    B[1] -= sin(KickAngle[1])/le
    #    A[1] += sin(KickAngle[2])/le
    #end

    E0=0.0
    # Integrator
    for m in 1:num_int_step
        x, px, y, py, z, δ = drift6_beti_new_sext(x, px, y, py, z, δ, L1, beti)
        x, px, y, py, z, δ = strthinkickrad!(x, px, y, py, z, δ, A, B, K1, E0, max_order, rad_const)
        x, px, y, py, z, δ = drift6_beti_new_sext(x, px, y, py, z, δ , L2, beti)
        x, px, y, py, z, δ = strthinkickrad!(x, px, y, py, z, δ, A, B, K2, E0, max_order, rad_const)
        x, px, y, py, z, δ = drift6_beti_new_sext(x, px, y, py, z, δ, L2, beti)
        x, px, y, py, z, δ = strthinkickrad!(x, px, y, py, z , δ, A, B, K1, E0, max_order, rad_const)
        x, px, y, py, z, δ = drift6_beti_new_sext(x, px, y, py, z, δ, L1, beti)
    end

    #if le > 0
    #    B[1] += sin(KickAngle[1]) / le
    #    A[1] -= sin(KickAngle[2]) / le
    #end

    return x, px, y, py, z, δ
end


function KQUADkick!(coords_in::CuDeviceVector{SVector{6,Float64},1}, s::KQUAD, num_particles::Int64, 
                    beti::Float64, E0::Float64, mass::Float64)

    #lost_flags = beam.lost_flag
    rad_const = 0.0

    tid = threadIdx().x
    bid = blockIdx().x
    block_size = blockDim().x
    gid = tid + (bid - 1) * block_size

    if gid <= num_particles
        x, px, y, py, z, δ = coords_in[gid]

        if s.PolynomB[1] == 0.0 && s.PolynomB[2] == 0.0 && s.PolynomB[3] == 0.0 && s.PolynomB[4] == 0.0
            #PolynomB[2] = s.k1
            PolynomB = (0.0, s.k1, 0.0, 0.0)
            if s.rad == 0
                x, px, y, py, z, δ = StrMPoleSymplectic4Pass!(x, px, y, py, z, δ, s.len, beti, s.PolynomA, PolynomB, s.mo, 
                                                                s.num_int_steps, num_particles)
                                            
            else
                if mass == m_e
                    rad_const = RAD_CONST_E * (E0 / m_e)^3
                elseif mass == m_p
                    rad_const = RAD_CONST_P * (E0 / m_p)^3
                else
                    rad_const = 0.0
                    #println("SR is not implemented for this particle mass.")
                end

                x, px, y, py, z, δ = StrMPoleSymplectic4RadPass!(x, px, y, py, z, δ, s.len, beti, s.PolynomA, PolynomB, s.mo, 
                                                                    s.num_int_steps, num_particles, rad_const, E0)
                
            end
        else
            PolynomB = (s.PolynomB[1], s.PolynomB[2], s.PolynomB[3] / 2.0, s.PolynomB[4] / 6.0)

            if s.rad == 0
                x, px, y, py, z, δ = StrMPoleSymplectic4Pass!(x, px, y, py, z, δ, s.len, beti, s.PolynomA, PolynomB, s.mo, 
                                                                s.num_int_steps, num_particles)
            else
                if mass == m_e
                    rad_const = RAD_CONST_E * (E0 / m_e)^3
                elseif mass == m_p
                    rad_const = RAD_CONST_P * (E0 / m_p)^3
                else
                    rad_const = 0.0
                    #println("SR is not implemented for this particle mass.")
                end
                x, px, y, py, z, δ = StrMPoleSymplectic4RadPass!(x, px, y, py, z, δ, s.len, beti, s.PolynomA, PolynomB, s.mo, 
                                                                    s.num_int_steps, num_particles, rad_const, E0)
            end
        end
        
        coords_in[gid] = SVector(x, px, y, py, z, δ)
    end
    return nothing
end

function KSEXTkick!(coords_in::CuDeviceVector{SVector{6,Float64},1}, s::KSEXT, num_particles::Int64, 
                    beti::Float64, E0::Float64, mass::Float64, gamma::Float64)

    rad_const = 0.0
    #lost_flags = particles.lost_flag
    
    tid = threadIdx().x
    bid = blockIdx().x
    block_size = blockDim().x
    gid = tid + (bid - 1) * block_size

    if gid <= num_particles

        x, px, y, py, z, δ = coords_in[gid]

        if s.PolynomB[1] == 0.0 && s.PolynomB[2] == 0.0 && s.PolynomB[3] == 0.0 && s.PolynomB[4] == 0.0
            PolynomB = (0.0, 0.0, s.k2 / 2.0, 0.0)

            if s.rad == 0
                x, px, y, py, z, δ = StrMPoleSymplectic4Pass!(x, px, y, py, z, δ, s.len, beti, s.PolynomA, PolynomB, s.mo, 
                                                                    s.num_int_steps, num_particles)
            else
                if mass == m_e
                    rad_const = RAD_CONST_E * (gamma)^3
                elseif mass == m_p
                    rad_const = RAD_CONST_P * (gamma)^3
                else
                    rad_const = 0.0
                    #println("SR is not implemented for this particle mass.")
                end

                x, px, y, py, z, δ = StrMPoleSymplectic4RadPass!(x, px, y, py, z, δ, s.len, beti, s.PolynomA, PolynomB, s.mo, 
                                                                    s.num_int_steps, num_particles, rad_const, E0)
                
            end
        else
            PolynomB = (s.PolynomB[1], s.PolynomB[2], s.PolynomB[3] / 2.0, s.PolynomB[4] / 6.0)
            
            if s.rad == 0
                x, px, y, py, z, δ = StrMPoleSymplectic4Pass!(x, px, y, py, z, δ, s.len, beti, s.PolynomA, PolynomB, s.mo, 
                                                                s.num_int_steps, num_particles)
            else
                if mass == m_e
                    rad_const = RAD_CONST_E * (gamma)^3
                elseif mass == m_p
                    rad_const = RAD_CONST_P * (gamma)^3
                else
                    rad_const = 0.0
                    #println("SR is not implemented for this particle mass.")
                end
                x, px, y, py, z, δ = StrMPoleSymplectic4RadPass!(x, px, y, py, z, δ, s.len, beti, s.PolynomA, PolynomB, s.mo, 
                                                                    s.num_int_steps, num_particles, rad_const, E0)
            end
        end
    coords_in[gid] = SVector(x, px, y, py, z, δ)
    end
    return nothing
end
        

function interact!(beam::BeamGPU{Float64}, ele::KQUAD)
    beti = 1.0 / beam.beta
    nmp = beam.nmp
    nb = ceil(Int, nmp / GLOBAL_BLOCK_SIZE)
    @cuda threads=GLOBAL_BLOCK_SIZE blocks=nb KQUADkick!(beam.coords, ele, nmp, beti, beam.energy, beam.m0)
    return nothing
end


function interact!(beam::BeamGPU{Float64}, ele::KSEXT)
    beti = 1.0 / beam.beta
    nmp = beam.nmp
    nb = ceil(Int, nmp / GLOBAL_BLOCK_SIZE)
    @cuda threads=GLOBAL_BLOCK_SIZE blocks=nb KSEXTkick!(beam.coords, ele, nmp, beti, beam.energy, beam.m0, beam.gamma)
    return nothing
end
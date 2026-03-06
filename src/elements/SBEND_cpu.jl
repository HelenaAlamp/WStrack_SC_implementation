# CPU version of SBEND (Extended Symplectic Bend) element
# Matches GPU version (SBEND_new.jl) but runs on CPU with explicit loops

using StaticArrays

function pxyz_cpu(dp1::Float64, px::Float64, py::Float64)
    arg = dp1*dp1 - px*px - py*py
    if arg < 0.0
        return 0.0 
    end
    return sqrt(arg)
end

# Check if particle is valid (transverse momentum not too large)
@inline function is_particle_valid_cpu(dp1::Float64, px::Float64, py::Float64)::Bool
    arg = dp1*dp1 - px*px - py*py
    return arg >= 0.0
end

function drift6_beti_cpu(x, px, y, py, ct, δ, L::Float64, beti::Float64)
    dp1 = beti + δ
    pz = pxyz_cpu(dp1, px, py)
    
    # Avoid division by zero: if pz is 0, particle is lost
    if pz == 0.0
        return x, px, y, py, ct, δ
    end
    
    normL = L / pz
    x  = x  + normL * px
    y  = y  + normL * py
    ct = ct + normL * dp1 - L * beti
    return x, px, y, py, ct, δ
end

function B2perp_cpu(bx::Float64, by::Float64, irho::Float64,
                    x::Float64, xpr::Float64, y::Float64, ypr::Float64)
    v_norm2 = 1.0 / ((1.0 + x*irho)^2 + xpr^2 + ypr^2)
    return ((by * (1.0 + x*irho))^2 + (bx *(1.0 + x*irho))^2 + (bx*ypr - by*xpr)^2) * v_norm2
end

# Horner evaluation for ReSum/ImSum
function eval_multipoles_cpu(x::Float64, y::Float64,
                             A::NTuple{4,Float64},
                             B::NTuple{4,Float64},
                             max_order::Int,
                             A1eff::Float64, B1eff::Float64)
    if max_order == 0
        return B1eff, A1eff
    end
    
    ReSum = B[max_order + 1]
    ImSum = A[max_order + 1]
    ReSumTemp = 0.0

    # Downward Horner: i = max_order-1 ... 0
    for i in (max_order-1):-1:0
        Bi = (i == 0) ? B1eff : B[i+1]
        Ai = (i == 0) ? A1eff : A[i+1]

        ReSumTemp = ReSum * x - ImSum * y + Bi
        ImSum     = ImSum * x + ReSum * y + Ai
        ReSum     = ReSumTemp
    end
    return ReSum, ImSum
end

function bndthinkick_cpu(x, px, y, py, ct, δ,
                        A::NTuple{4,Float64},
                        B::NTuple{4,Float64},
                        L::Float64, irho::Float64,
                        max_order::Int, beti::Float64,
                        A1eff::Float64, B1eff::Float64)
    ReSum, ImSum = eval_multipoles_cpu(x, y, A, B, max_order, A1eff, B1eff)

    px = px - L * (ReSum - (δ - x * irho) * irho)
    py = py + L * ImSum
    ct = ct + L * irho * x * beti
    return x, px, y, py, ct, δ
end

function bndthinkickrad_cpu(x, px, y, py, ct, δ,
                           A::NTuple{4,Float64},
                           B::NTuple{4,Float64},
                           L::Float64, irho::Float64,
                           E0::Float64, max_order::Int, beti::Float64,
                           A1eff::Float64, B1eff::Float64)
    ReSum, ImSum = eval_multipoles_cpu(x, y, A, B, max_order, A1eff, B1eff)

    # Sands radiation constant [m]/[GeV^3]
    CRAD = CGAMMA * (E0^3) / (2.0*pi*1e27)

    # angles from momentums
    p_norm = 1.0 / (beti + δ)
    xpr = px * p_norm
    ypr = py * p_norm

    B2P = B2perp_cpu(ImSum, ReSum + irho, irho, x, xpr, y, ypr)

    dp0 = δ
    δ = δ - CRAD * (beti + δ)^2 * B2P * (1.0 + x*irho + (xpr^2 + ypr^2)/2.0) * L

    # momenta after energy loss
    p_norm2 = 1.0 / (beti + δ)
    px = xpr / p_norm2
    py = ypr / p_norm2

    # kick
    px = px - L * (ReSum - (dp0 - x*irho)*irho)
    py = py + L * ImSum

    ct = ct + L * irho * x * beti
    return x, px, y, py, ct, δ
end

# CPU version of symplectic bend pass
function sbend_symplectic_pass6_cpu!(coords::Vector{SVector{6,Float64}},
                                     nmp::Int, ele, beti::Float64,
                                     A::NTuple{4,Float64},
                                     B::NTuple{4,Float64})
    
    le   = ele.len
    irho = ele.angle / ele.len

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

    # Compute effective A1/B1 (entrance dipole kicks)
    B1eff = B[1] - sin(ele.kick1) / le
    A1eff = A[1] + sin(ele.kick2) / le

    # Process each particle
    for gid in 1:nmp
        x, px, y, py, ct, δ = coords[gid]

        # Integrator loop
        for m in 1:Int(ele.num_int_steps)
            x,px,y,py,ct,δ = drift6_beti_cpu(x,px,y,py,ct,δ, L1, beti)
            if ele.rad == 0
                x,px,y,py,ct,δ = bndthinkick_cpu(x,px,y,py,ct,δ, A,B, K1, irho, Int(ele.max_order), beti, A1eff, B1eff)
            else
                x,px,y,py,ct,δ = bndthinkickrad_cpu(x,px,y,py,ct,δ, A,B, K1, irho, ele.E0, Int(ele.max_order), beti, A1eff, B1eff)
            end

            x,px,y,py,ct,δ = drift6_beti_cpu(x,px,y,py,ct,δ, L2, beti)
            if ele.rad == 0
                x,px,y,py,ct,δ = bndthinkick_cpu(x,px,y,py,ct,δ, A,B, K2, irho, Int(ele.max_order), beti, A1eff, B1eff)
            else
                x,px,y,py,ct,δ = bndthinkickrad_cpu(x,px,y,py,ct,δ, A,B, K2, irho, ele.E0, Int(ele.max_order), beti, A1eff, B1eff)
            end

            x,px,y,py,ct,δ = drift6_beti_cpu(x,px,y,py,ct,δ, L2, beti)
            if ele.rad == 0
                x,px,y,py,ct,δ = bndthinkick_cpu(x,px,y,py,ct,δ, A,B, K1, irho, Int(ele.max_order), beti, A1eff, B1eff)
            else
                x,px,y,py,ct,δ = bndthinkickrad_cpu(x,px,y,py,ct,δ, A,B, K1, irho, ele.E0, Int(ele.max_order), beti, A1eff, B1eff)
            end

            x,px,y,py,ct,δ = drift6_beti_cpu(x,px,y,py,ct,δ, L1, beti)
        end

        coords[gid] = SVector(x,px,y,py,ct,δ)
    end

    return nothing
end

# CPU interact function for Beam (not BeamGPU)
function interact!(beam::Beam{Float64}, b::SBEND)
    beti = 1.0 / beam.beta
    sbend_symplectic_pass6_cpu!(beam.coords, beam.nmp, b, beti, b.PolynomA, b.PolynomB)
    return nothing
end

# Check if particle is valid or lost
@inline function is_particle_valid(dp1::Float64, px::Float64, py::Float64)::Bool
    arg = dp1*dp1 - px*px - py*py
    return arg >= 0.0
end


function B2perp(bx::Float64, by::Float64, irho::Float64,
                            x::Float64, xpr::Float64, y::Float64, ypr::Float64)
    v_norm2 = 1.0 / ((1.0 + x*irho)^2 + xpr^2 + ypr^2)
    return ((by * (1.0 + x*irho))^2 + (bx *(1.0 + x*irho))^2 + (bx*ypr - by*xpr)^2) * v_norm2
end


# Simplified bndthinkick following AT reference structure
function bndthinkick_device(x, px, y, py, ct, δ,
                           A::NTuple{4,Float64},
                           B::NTuple{4,Float64},
                           L::Float64, irho::Float64,
                           max_order::Int, beti::Float64)
    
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
    px = px - L * (ReSum - (δ - x * irho) * irho)
    py = py + L * ImSum
    ct = ct + L * irho * x * beti
    
    return x, px, y, py, ct, δ
end


# Simplified bndthinkickrad following same structure
function bndthinkickrad_device(x, px, y, py, ct, δ,
                              A::NTuple{4,Float64},
                              B::NTuple{4,Float64},
                              L::Float64, irho::Float64,
                              E0::Float64, max_order::Int, beti::Float64)

    # Horner's method for multipole evaluation
    ReSum = @inbounds B[max_order + 1]
    ImSum = @inbounds A[max_order + 1]
    ReSumTemp = 0.0
    
    # Sands radiation constant [m]/[GeV^3] M.Sands (4.1)
    CRAD = CGAMMA * (E0^3) / (2.0*pi*1e27)

    @inbounds for i in max_order-1:-1:0
        ReSumTemp = ReSum * x - ImSum * y + B[i+1]
        ImSum = ImSum * x + ReSum * y + A[i+1]
        ReSum = ReSumTemp
    end


    # angles from momentums
    p_norm = 1.0 / (1.0*beti + δ)
    x0 = x
    xpr = px * p_norm
    y0 = y
    ypr = py * p_norm

    B2P = B2perp(ImSum, ReSum + irho, irho, x0, xpr, y0, ypr)

    dp0 = δ
    δ = δ - CRAD * (1.0*beti + δ)^2 * B2P * (1.0 + x*irho + (xpr^2 + ypr^2)/2.0) * L

    # momenta after energy loss
    p_norm2 = 1.0 / (1.0*beti + δ)
    px = xpr / p_norm2
    py = ypr / p_norm2

    # kick
    px = px - L * (ReSum - (dp0 - x*irho)*irho)
    py = py + L * ImSum
    ct = ct + L * irho * x * beti
    
    return x, px, y, py, ct, δ
end


export SBEND
export maxorder_from_polyB
function maxorder_from_polyB(PolynomB::NTuple{4,Float64})::Int32
    # same logic as your if-chain, but returns an Int32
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

struct SBEND <: BeamElement
    exact::Bool
    len::Float64
    angle::Float64
    e1::Float64
    e2::Float64
    PolynomB::NTuple{4,Float64}
    PolynomA::NTuple{4,Float64}
    max_order::Int32
    num_int_steps::Int32
    rad::Int32
    E0::Float64
    fint1::Float64
    fint2::Float64
    gap::Float64
    FringeBendEntrance::Int64
    FringeBendExit::Int64
    FringeQuadEntrance::Int64
    FringeQuadExit::Int64
    kick1::Float64
    kick2::Float64
end

function SBEND(exact::Bool, len::Float64, angle::Float64, e1::Float64, e2::Float64,
               PolynomB::NTuple{4,Float64}=(0.0,0.0,0.0,0.0), #inverted respect to JuTrack because hsr has only PolyB
               PolynomA::NTuple{4,Float64}=(0.0,0.0,0.0,0.0),
               num_int_steps::Integer=10, #10 on Jutrack
               rad::Integer=0,
               E0::Float64=0.0,
               fint1::Float64=0.0, fint2::Float64=0.0, gap::Float64=0.0,
               FringeBendEntrance::Integer=1, FringeBendExit::Integer=1,
               FringeQuadEntrance::Integer=0, FringeQuadExit::Integer=0,
               kick1::Float64=0.0,
               kick2::Float64=0.0)

    mo = maxorder_from_polyB(PolynomB)

    return SBEND(exact, len, angle, e1, e2,
                 PolynomB, PolynomA,
                 mo, Int32(num_int_steps), 
                 Int32(rad), E0,
                 fint1, fint2, gap,
                 FringeBendEntrance, FringeBendExit,
                 FringeQuadEntrance, FringeQuadExit,
                 kick1, kick2)
end


# -----------------------------
# Kernel: symplectic bend pass (core integrator)
# coords: SVector( x, px, y, py, ct, δ )
# A/B: device vectors
# -----------------------------

# misalignment is 0.0

export sbend_symplectic_pass6!
function sbend_symplectic_pass6!(coords::CuDeviceVector{SVector{6,Float64},1},
                                 nmp::Int, beti::Float64, ele::SBEND,
                                 A::NTuple{4,Float64},
                                 B::NTuple{4,Float64},
                                 lost_flags::CuDeviceVector{Int32,1})

    tid = threadIdx().x
    bid = blockIdx().x
    block_size = blockDim().x
    gid = tid + (bid - 1) * block_size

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

    #B[1] -= sin(KickAngle[1]) / le #but kickangle is 0.0
    #A[1] += sin(KickAngle[2]) / le

    if gid <= nmp

        x, px, y, py, ct, δ = coords[gid]

        # === Inline edge focus entrance (device-compatible version) ===
        # This replaces the call to edge_fringe_entrance!
        if ele.fint1 == 0.0 || ele.gap == 0.0 || ele.FringeBendEntrance == 0
            fringecorr = 0.0
        else
            sedge = sin(ele.e1)
            cedge = cos(ele.e1)
            fringecorr = irho * ele.gap * ele.fint1 * (1.0 + sedge^2) / cedge
        end

            
        fx = irho * tan(ele.e1)
        # Using method 1 (legacy) as default
        fy = irho * tan(ele.e1 - fringecorr / (1.0 + δ))
            
        px += x * fx
        py -= y * fy
        

        # # Quadrupole gradient fringe entrance is 0.0

        # Integrator loop
        for m in 1:Int(ele.num_int_steps)

            # loss issues in SBEND
            #dp1 = beti + δ
            #if !is_particle_valid(dp1, px, py)
            #    lost_flags[gid] = Int32(1)
            #    break
            #end
            
            #drift
            NormL = L1 / sqrt(1.0 + 2.0*δ*beti + δ^2 - px^2 - py^2)
            ct += NormL * (1.0*beti + δ) - L1*beti
            x += NormL * px
            y += NormL * py

            if ele.rad == 0
                x,px,y,py,ct,δ = bndthinkick_device(x,px,y,py,ct,δ, A, B, K1, irho, Int(ele.max_order), beti)
            else
                x,px,y,py,ct,δ = bndthinkickrad_device(x,px,y,py,ct, δ, A, B, K1, irho, ele.E0, Int(ele.max_order), beti)
            end

            #drift
            NormL = L2 / sqrt(1.0 + 2.0*δ*beti + δ^2 - px^2 - py^2)
            ct += NormL * (1.0*beti + δ) - L2*beti
            x += NormL * px
            y += NormL * py

            if ele.rad == 0
                x,px,y,py,ct,δ = bndthinkick_device(x,px,y,py,ct,δ, A, B, K2, irho, Int(ele.max_order), beti)
            else
                x,px,y,py,ct,δ = bndthinkickrad_device(x,px,y,py,ct,δ, A, B, K2, irho, ele.E0, Int(ele.max_order), beti)
            end

            #drift
            NormL = L2 / sqrt(1.0 + 2.0*δ*beti + δ^2 - px^2 - py^2)
            ct += NormL * (1.0*beti + δ) - L2*beti
            x += NormL * px
            y += NormL * py
            
            if ele.rad == 0
                x,px,y,py,ct,δ = bndthinkick_device(x,px,y,py,ct,δ, A,B, K1, irho, Int(ele.max_order), beti)
            else
                x,px,y,py,ct,δ = bndthinkickrad_device(x,px,y,py,ct,δ, A,B, K1, irho, ele.E0, Int(ele.max_order), beti)
            end

            #drift
            NormL = L1 / sqrt(1.0 + 2.0*δ*beti + δ^2 - px^2 - py^2)
            ct += NormL * (1.0*beti + δ) - L1*beti
            x += NormL * px
            y += NormL * py

        end

        #=if lost_flags[gid] == 0
            dp1 = beti + δ
            if !is_particle_valid(dp1, px, py)
                lost_flags[gid] = Int32(1)
            end
        end=#

        # === Inline edge focus exit (device-compatible version) ===
        # This replaces the call to edge_fringe_exit!

        if ele.fint2 == 0.0 || ele.gap == 0.0 || ele.FringeBendExit == 0
            fringecorr = 0.0
        else
            sedge = sin(ele.e2)
            cedge = cos(ele.e2)
            fringecorr = irho * ele.gap * ele.fint2 * (1.0 + sedge^2) / cedge
        end
            
        fx = irho * tan(ele.e2)
        # Using method 1 (legacy) as default
        fy = irho * tan(ele.e2 - fringecorr / (1.0 + δ))
            
        px += x * fx
        py -= y * fy

        coords[gid] = SVector(x, px, y, py, ct, δ)
    end

    #B[1] += sin(KickAngle[1]) / le #but kickangle is 0.0
    #A[1] -= sin(KickAngle[2]) / le

    return nothing
end



function interact!(beam::BeamGPU{Float64}, b::SBEND)
    #if b.exact
    beti = 1.0 / beam.beta
    #else
    #    beti = 1.0
    #end

    nmp = beam.nmp
    nb = ceil(Int, nmp / GLOBAL_BLOCK_SIZE)
    @cuda threads=GLOBAL_BLOCK_SIZE blocks=nb sbend_symplectic_pass6!(beam.coords, nmp, beti, b, b.PolynomA, b.PolynomB, beam.lost)
    return nothing
end

# Symplectic - dpz through Ji Qiang 
# Qiang, J., 2018. “A two-and-a-half dimensional symplecticspace-charge solver”, LBNL report, LBNL-2001674

include("/home/alampres/WSTrack.jl-main/src/utils/integrator_ef_Ji.jl")

export SC_lens
mutable struct SC_lens{T} <: BeamElement
    name::String
    sx::Float64
    sy::Float64
    w::Float64
    ds::T
end


SC_lens(name::String, sx::Float64, sy::Float64, w::Float64, ds::T) where {T} = SC_lens{T}(name, sx, sy, w, ds)



# BE function
function Bassetti_Erskine!(x::T, y::T, sig11::T, sig33::T) where {T}
    z1 = ( sqrt(sig33/sig11)*x + sqrt(sig11/sig33)*y*im )/sqrt( 2*(sig11 - sig33) )
    z2 = (x + y*im)/sqrt( 2*(sig11 - sig33) )
    ef = -sqrt(2*pi/(sig11 - sig33)) * (faddeeva(z2) - faddeeva(z1)*exp(-x^2/sig11/2 -y^2/sig33/2))
    ux = ef.im #ux = ef.re in EPIC.jl
    uy = ef.re #uy = -ef.im in EPIC.jl
    
    return ux, uy
end

# phi(0,0) for 2.5D
function get_phi00!(sx::Float64, sy::Float64)
    if sx + sy <= 0
        phi_00 = 0.0  # or handle appropriately
    else
        phi_00 = (0.577 + log(2) - log((sx + sy) * 0.5))  # missing *lambda_z
    end
    return phi_00
end


export _spacecharge_fields!
# precompute per-particle fields (on GPU)
function _spacecharge_fields!(coords_in::CuDeviceVector{SVector{D,T},1},
                            lost_d::CuDeviceVector{Int32,1},
                            sig11::Float64, sig33::Float64, sig55::Float64, nmp::Int, factorSC) where {D,T}

    tid = threadIdx().x
    bid = blockIdx().x
    block_size = blockDim().x
    gid = tid + (bid - 1) * block_size

    σx = sqrt(sig11)
    σy = sqrt(sig33)
    phi00 = get_phi00!(σx, σy) # can simplify this
    

    sqrt2π_sz = 1.0 / sqrt(2π) / sqrt(sig55)

    if gid <= nmp

        #if lost_d[gid] == 0
        x, px, y, py, z, pz = coords_in[gid]

        # compute Basetti-Erskine
        ux, uy = Bassetti_Erskine!(x, y, sig11, sig33)
        # compute integral for z-Electric field
        E_xyz = potInt_gpu(0.001, 101, x, y, sig11, sig33)
        
        lambda_z = sqrt2π_sz * exp(-0.5 * z^2 / sig55)
        dlambda_z_dz = -lambda_z * z / sig55

        px -= ux * factorSC * lambda_z
        py -= uy * factorSC * lambda_z
        pz += factorSC * (E_xyz[3] + phi00) * dlambda_z_dz

        coords_in[gid] = SVector{6,T}(x, px, y, py, z, pz)

    end
    return nothing
end

################################
###### in interact_pre! #######
function interact!(beam::BeamGPU{T}, sc_lens::SC_lens{T}) where {T}

    nmp = beam.nmp
    coords_d = beam.coords
    lost_d = beam.lost
    
    #factorSC = 2*beam.r0/beam.beta^2/beam.gamma^3*beam.num_particle*sc_lens.ds
    factorSC = beam.perv*sc_lens.ds

    _, cov = covariance(beam)
    sig11 = cov[1,1]
    sig33 = cov[3,3]
    sig55 = cov[5,5]

    if sig11 <= 0 || sig33 <= 0 || sig55 <= 0 || abs(sig11 - sig33) < 1e-13
        error("Invalid beam sigmas: sig11=$sig11, sig33=$sig33, sig55=$sig55 must be positive and not abs($sig11 - $sig33) < 1e-12")
    end

    if isnan(sig11) || isnan(sig33) || isnan(sig55)
        error("Invalid beam sigmas: sig11=$sig11, sig33=$sig33, sig55=$sig55 must be finite")
    end

    # gpu kernel
    nb = ceil(Int, nmp / GLOBAL_BLOCK_SIZE)
    @cuda threads=GLOBAL_BLOCK_SIZE blocks=nb _spacecharge_fields!(coords_d, lost_d, sig11, sig33, sig55, nmp, factorSC)
    
    # Mark particles with NaN/Inf as lost, do not error
    coords_cpu = Array(coords_d)
    lost_cpu = Array(lost_d)
    for i in 1:nmp
        if any(x -> isnan(x) || isinf(x), coords_cpu[i])
            lost_cpu[i] = 1 # Mark as lost
        end
    end
    lost_d .= cu(lost_cpu)

    #return sig11, sig33
end



function interact!(beam::BeamGPU{T}, sc_lens::SC_lens{T}, sx, sy, w) where {T}

    nmp = beam.nmp
    coords_d = beam.coords   # CuDeviceVector of SVector{6,T}
    lost_d = beam.lost
    
    #factorSC = 2*beam.r0/beam.beta^2/beam.gamma^3*beam.num_particle*sc_lens.ds
    factorSC = beam.perv*sc_lens.ds

    nmp, cov = covariance(beam)
    σx_eff = sqrt(cov[1,1])*(1-w) + sx*w
    σy_eff = sqrt(cov[3,3])*(1-w) + sy*w
    sig11  = σx_eff^2
    sig33  = σy_eff^2
    sig55 = cov[5,5]

    if sx <= 0 || sy <= 0
        println("Warning: sx=$sx, sy=$sy are invalid (must be positive)")
    end

    if sig11 <= 0 || sig33 <= 0 || sig55 <= 0 || abs(sig11 - sig33) < 1e-13
        error("Invalid beam sigmas: sig11=$sig11, sig33=$sig33, sig55=$sig55 must be positive and not abs($sig11 - $sig33) < 1e-12")
    end

    if isnan(sig11) || isnan(sig33) || isnan(sig55)
        error("Invalid beam sigmas: sig11=$sig11, sig33=$sig33, sig55=$sig55 must be finite")
    end

    # gpu kernel
    nb = ceil(Int, nmp / GLOBAL_BLOCK_SIZE)
    @cuda threads=GLOBAL_BLOCK_SIZE blocks=nb _spacecharge_fields!(coords_d, lost_d, sig11, sig33, sig55, nmp, factorSC)
    
    # Mark particles with NaN/Inf as lost, do not error
    coords_cpu = Array(coords_d)
    lost_cpu = Array(lost_d)
    for i in 1:nmp
        if any(x -> isnan(x) || isinf(x), coords_cpu[i])
            lost_cpu[i] = 1 # Mark as lost
        end
    end
    lost_d .= cu(lost_cpu)

    #return sig11, sig33
end



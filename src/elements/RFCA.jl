export RFCA
struct RFCA <: BeamElement
    exact::Bool
    philag::Float64
    len::Float64
    volt::Float64      #peak voltage
    freq::Float64      #RF frequency
    energy::Float64    #reference energy
    h::Int             #harmonic number
    lag::Float64
end


const C0 = 2.99792458e8
function rfca6!(coords_in::CuDeviceVector{SVector{6,Float64},1}, nmp::Int, rf::RFCA, T0::Float64,
                beta::Float64, beti::Float64, nturn::Int)

    #defined as 0.0 from lattice

    tid = threadIdx().x
    bid = blockIdx().x
    block_size = blockDim().x
    gid = tid + (bid - 1) * block_size

    if gid <= nmp
        x, px, y, py, z, δ = coords_in[gid]

        nv = rf.volt / rf.energy
        L  = rf.len

        if L == 0.0
            δ += -nv * sin(2*pi * rf.freq * ((z - rf.lag) / C0 - (rf.h / rf.freq - T0) * nturn) - rf.philag) / beta^2
        else
            halfL = 0.5 * L

            #half drift
            NormL = halfL / sqrt(1.0 + 2.0*δ*beti + δ^2 - px^2 - py^2)
            z += NormL * (1.0*beti + δ) - halfL*beti

            x += NormL * px
            y += NormL * py

            #RF kick on δ
            δ += -nv * sin(2*pi * rf.freq * ((z - rf.lag) / C0 - (rf.h / rf.freq - T0) * nturn) - rf.philag) / beta^2

            #half drift
            NormL = halfL / sqrt(1.0 + 2.0*δ*beti + δ^2 - px^2 - py^2)
            z += NormL * (1.0*beti + δ) - halfL*beti

            x += NormL * px
            y += NormL * py

        end
        coords_in[gid] = SVector(x, px, y, py, z, δ)
    end

    return nothing
end


function rfca6_linear!(coords_in::CuDeviceVector{SVector{6,Float64},1}, nmp::Int, rf::RFCA, T0::Float64,
                beta::Float64, beti::Float64, nturn::Int)

    #defined as 0.0 from lattice

    tid = threadIdx().x
    bid = blockIdx().x
    block_size = blockDim().x
    gid = tid + (bid - 1) * block_size

    if gid <= nmp
        x, px, y, py, z, δ = coords_in[gid]

        nv = rf.volt / rf.energy
        L  = rf.len

        if L == 0.0
            δ += -nv * sin(2*pi * rf.freq * ((z - rf.lag) / C0 - (rf.h / rf.freq - T0) * nturn) - rf.philag) / beta^2
        else
            halfL = 0.5 * L

            #half drift
            NormL = halfL / (1.0 + δ)
            z += NormL * (px^2 + py^2) / (2.0*(1.0+δ))

            x += NormL * px
            y += NormL * py

            #RF kick on δ
            δ += -nv * sin(2*pi * rf.freq * ((z - rf.lag) / C0 - (rf.h / rf.freq - T0) * nturn) - rf.philag) / beta^2

            #half drift
            NormL = halfL / (1.0 + δ)
            z += NormL * (px^2 + py^2) / (2.0*(1.0+δ))

            x += NormL * px
            y += NormL * py

        end
        coords_in[gid] = SVector(x, px, y, py, z, δ)
    end

    return nothing
end


function interact!(beam::BeamGPU{T}, rf::RFCA) where {T}
    if rf.exact
        beti = 1.0 / beam.beta
    else
        beti = 1.0
    end
    nmp = beam.nmp
    nb = ceil(Int, nmp / GLOBAL_BLOCK_SIZE)
    #T0=1.0/ele.freq  #circumf/(beam.beta * C0), = beam.T0 = T0 - revolution period (s) 
    T0 = 0.0

    @cuda threads=GLOBAL_BLOCK_SIZE blocks=nb rfca6!(beam.coords,
        nmp,
        rf,
        T0,
        beam.beta,
        beti,
        0  #nturn
        )

    return nothing
end




# CPU version
function rfca6_cpu!(coords_in::Vector{SVector{6,Float64}}, nmp::Int, rf::RFCA, T0::Float64,
                beta::Float64, beti::Float64, nturn::Int)

    for i in 1:nmp
        x, px, y, py, z, δ = coords_in[i]

        nv = rf.volt / rf.energy
        L  = rf.len

        if L == 0.0
            δ += -nv * sin(2*pi * rf.freq * ((z - rf.lag) / C0 - (rf.h / rf.freq - T0) * nturn) - rf.philag) / beta^2
        else
            halfL = 0.5 * L

            #half drift
            NormL = halfL / sqrt(1.0 + 2.0*δ*beti + δ^2 - px^2 - py^2)
            z += NormL * (1.0*beti + δ) - halfL*beti
            x += NormL * px
            y += NormL * py

            #RF kick on δ
            δ += -nv * sin(2*pi * rf.freq * ((z - rf.lag) / C0 - (rf.h / rf.freq - T0) * nturn) - rf.philag) / beta^2

            #half drift
            NormL = halfL / sqrt(1.0 + 2.0*δ*beti + δ^2 - px^2 - py^2)
            z += NormL * (1.0*beti + δ) - halfL*beti
            x += NormL * px
            y += NormL * py
        end

        coords_in[i] = SVector(x, px, y, py, z, δ)
    end

    return nothing
end


function rfca6_linear_cpu!(coords_in::Vector{SVector{6,Float64}}, nmp::Int, rf::RFCA, T0::Float64,
                beta::Float64, beti::Float64, nturn::Int)

    for i in 1:nmp
        x, px, y, py, z, δ = coords_in[i]

        nv = rf.volt / rf.energy
        L  = rf.len

        if L == 0.0
            δ += -nv * sin(2*pi * rf.freq * ((z - rf.lag) / C0 - (rf.h / rf.freq - T0) * nturn) - rf.philag) / beta^2
        else
            halfL = 0.5 * L

            #half drift
            NormL = halfL / (1.0 + δ)
            z += NormL * (px^2 + py^2) / (2.0*(1.0+δ))
            x += NormL * px
            y += NormL * py

            #RF kick on δ
            δ += -nv * sin(2*pi * rf.freq * ((z - rf.lag) / C0 - (rf.h / rf.freq - T0) * nturn) - rf.philag) / beta^2

            #half drift
            NormL = halfL / (1.0 + δ)
            z += NormL * (px^2 + py^2) / (2.0*(1.0+δ))
            x += NormL * px
            y += NormL * py
        end

        coords_in[i] = SVector(x, px, y, py, z, δ)
    end

    return nothing
end


function interact!(beam::Beam{Float64}, rf::RFCA)
    if rf.exact
        beti = 1.0 / beam.beta
    else
        beti = 1.0
    end
    T0 = 0.0
    
    if rf.exact
        rfca6_cpu!(beam.coords, beam.nmp, rf, T0, beam.beta, beti, 0)
    else
        rfca6_linear_cpu!(beam.coords, beam.nmp, rf, T0, beam.beta, beti, 0)
    end
    
    return nothing
end





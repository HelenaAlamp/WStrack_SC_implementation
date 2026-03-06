#QUAD map
export QUAD
struct QUAD <: BeamElement
    exact::Bool
    len::Float64
    k1::Float64
end


#from JuTrack
function quad6__!(coords_in::CuDeviceVector{SVector{6,Float64},1}, nmp::Int, beti::Float64, q::QUAD)

    tid = threadIdx().x
    bid = blockIdx().x
    bdim = blockDim().x
    gid  = tid + (bid - 1) * bdim
    
    if gid <= nmp
        x, px, y, py, z, δ = coords_in[gid]

        if iszero(q.k1)
            
            if q.exact
                if (1.0 + 2.0*δ*beti + δ^2 - px^2 - py^2) <= 0.0
                    # Particle is lost
                    x = NaN
                    px = NaN
                    y = NaN
                    py = NaN
                    z = NaN
                    δ = NaN
                else
                    NormL = q.len / sqrt(1.0 + 2.0*δ*beti + δ^2 - px^2 - py^2)
                    z += NormL * (1.0*beti + δ) - q.len*beti

                    x += NormL * px
                    y += NormL * py

                    coords_in[gid] = SVector(x, px, y, py, z, δ)
                end
            else
                #thin lens approximation
                NormL = q.len / (1.0 + δ)
                z += NormL * (px^2 + py^2) / (2.0*(1.0+δ)) # for linearized approximation
                
                x += NormL * px
                y += NormL * py

                coords_in[gid] = SVector(x, px, y, py, z, δ)
            end
        

        else
            p_norm = 1.0 / (1.0 + δ)
            x0 = x
            xpr = px*p_norm
            y0 = y
            ypr = py*p_norm
            
            g  = abs(q.k1)/(1.0 + δ)
            t  = sqrt(g)
            lt = q.len * t
            
            if q.k1>0
                MHD = cos(lt)
                M12 = sin(lt)/t
                M21 = -M12*g
                MVD = cosh(lt)
                M34 = sinh(lt)/t
                M43 = M34*g
            else
                MHD = cosh(lt)
                M12 = sinh(lt)/t
                M21 = M12*g
                MVD = cos(lt)
                M34 = sin(lt)/t
                M43 = -M34*g
            end

            x  = MHD*x0 + M12*xpr
            px = (M21*x0 + MHD*xpr)/p_norm
            y =  MVD*y0 + M34*ypr
            py = (M43*y0 + MVD*ypr)/p_norm

            z += g*(x0*x0*(q.len-MHD*M12)-y0*y0*(q.len-MVD*M34))/4.0
            z += (xpr*xpr*(q.len+MHD*M12)+ypr*ypr*(q.len+MVD*M34))/4.0
            z += (x0*xpr*M12*M21 + y0*ypr*M34*M43)/2.0


        end
        coords_in[gid] = SVector(x, px, y, py, z, δ)
    end
    return nothing
    
end

function interact!(beam::BeamGPU{T}, quad::QUAD) where {T}
    if quad.exact
        beti = 1.0 / beam.beta
    else
        beti = 1.0
    end

    nmp = beam.nmp
    nb = ceil(Int, nmp / GLOBAL_BLOCK_SIZE)
    @cuda threads=GLOBAL_BLOCK_SIZE blocks=nb quad6__!(beam.coords, nmp, beti, quad)
    return nothing
end





# CPU version
function quad6_cpu!(coords_in::Vector{SVector{6,Float64}}, nmp::Int, beti::Float64, q::QUAD)

    for i in 1:nmp
        x, px, y, py, z, δ = coords_in[i]

        if iszero(q.k1)
            # Inline drift calculation (can't call drift6! kernel from within kernel)
            if q.exact
                if (1.0 + 2.0*δ*beti + δ^2 - px^2 - py^2) <= 0.0
                    # Particle is lost
                    x = NaN
                    px = NaN
                    y = NaN
                    py = NaN
                    z = NaN
                    δ = NaN
                else
                    NormL = q.len / sqrt(1.0 + 2.0*δ*beti + δ^2 - px^2 - py^2)
                    z += NormL * (1.0*beti + δ) - q.len*beti
                    x += NormL * px
                    y += NormL * py
                end
            else
                #thin lens approximation
                NormL = q.len / (1.0 + δ)
                z += NormL * (px^2 + py^2) / (2.0*(1.0+δ)) # for linearized approximation
                x += NormL * px
                y += NormL * py
            end
            coords_in[i] = SVector(x, px, y, py, z, δ)

        else
            p_norm = 1.0 / (1.0 + δ)
            xpr = px*p_norm
            ypr = py*p_norm
            
            g  = abs(q.k1)/(1.0 + δ)
            t  = sqrt(g)
            lt = q.len * t
            
            if q.k1>0
                MHD = cos(lt)
                M12 = sin(lt)/t
                M21 = -M12*g
                MVD = cosh(lt)
                M34 = sinh(lt)/t
                M43 = M34*g
            else
                MHD = cosh(lt)
                M12 = sinh(lt)/t
                M21 = M12*g
                MVD = cos(lt)
                M34 = sin(lt)/t
                M43 = -M34*g
            end


            x0 = x
            x  = MHD*x0 + M12*xpr
            px = (M21*x0 + MHD*xpr)/p_norm

            y0 = y
            y =  MVD*y0 + M34*ypr
            py = (M43*y0 + MVD*ypr)/p_norm

            z += g*(x0*x0*(q.len-MHD*M12)-y0*y0*(q.len-MVD*M34))/4.0
            z += (xpr*xpr*(q.len+MHD*M12)+ypr*ypr*(q.len+MVD*M34))/4.0
            z += (x0*xpr*M12*M21 + y0*ypr*M34*M43)/2.0

        end
        coords_in[i] = SVector(x, px, y, py, z, δ)
    end
    return nothing
    
end


function interact!(beam::Beam{Float64}, quad::QUAD)
    if quad.exact
        beti = 1.0 / beam.beta
    else
        beti = 1.0
    end
    quad6_cpu!(beam.coords, beam.nmp, beti, quad)
    return nothing
end
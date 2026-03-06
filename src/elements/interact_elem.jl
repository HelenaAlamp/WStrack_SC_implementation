struct Lattice{T<:BeamElement}
    elements::Vector{T}
end

function check_coords(beam_gpu; elem_idx=nothing, elem_type=nothing)
    coords_cpu = Array(beam_gpu.coords)

    for (i, v) in enumerate(coords_cpu)
        # v is SVector{6,Float64}
        for (j, x) in enumerate(v)
            if !isfinite(x)
                error("""
                Non-finite coordinate detected
                Element index: $elem_idx
                Element type:  $elem_type
                Particle:      $i
                Coordinate:    $j
                Value:         $x
                """)
            end
        end
    end
end



const DEBUG_TRACKING = true
function interact!(beam_gpu, seq::Lattice)
    for (i, elem) in enumerate(seq.elements)

        if typeof(elem) <: SC_lens
            # Call the smoothed SC_lens interaction
            interact!(beam_gpu, elem, elem.sx, elem.sy, elem.w)
        else
            interact!(beam_gpu, elem)
        end

        #CUDA.synchronize()
        """if DEBUG_TRACKING
            check_coords(
                beam_gpu;
                elem_idx = i,
                elem_type = typeof(elem)
            )
        end"""
    end
    return nothing
end

export interact_pre!
function interact_pre!(beam_gpu, seq::Lattice)
    
    # Import the Printer utility
    #include("../diagnosis/printer.jl")
    #using .Main.Printer

    for (i, elem) in enumerate(seq.elements)
        interact!(beam_gpu, elem)
        #CUDA.synchronize()
    end
    return nothing
end


export interact_rec!
function interact_rec!(beam_gpu, seq::Lattice; recorder::Union{Nothing,Function}=nothing)
    # Optional recorder gets called after each element: recorder(beam_gpu, idx, elem)
    for (i, elem) in enumerate(seq.elements)
        interact!(beam_gpu, elem)
        recorder === nothing || recorder(beam_gpu, i, elem)
        #CUDA.synchronize()
    end
    return nothing
end


# CPU version for Lattice (dispatches to CPU element handlers)
function interact_cpu!(beam, seq::Lattice)
    for elem in seq.elements
        interact_cpu!(beam, elem)
    end
    return nothing
end



"""
function interact!(beam_gpu, seq::Lattice)
    for elem in seq.elements
        interact!(beam_gpu, elem)
        #CUDA.synchronize()  # forces any GPU errors to appear here
    
    end
    return nothing
end"""


"""
function interact_spacecharge!(beam_gpu, sc_lens, betx1, bety1, alx1, aly1,
                           betx2, bety2, alx2, aly2, phi_x, phi_y, nSC)
    for k in 1:nSC
        TM = TransferMap4D(betx1=betx1, bety1=bety1, alx1=alx1, aly1=aly1,
                           betx2=betx2, bety2=bety2, alx2=alx2, aly2=aly2,
                           Qx=phi_x[k], Qy=phi_y[k])
        invTM = InverseTransferMap4D(betx1=betx1, bety1=bety1, alx1=alx1, aly1=aly1,
                           betx2=betx2, bety2=bety2, alx2=alx2, aly2=aly2,
                           Qx=phi_x[k], Qy=phi_y[k])

        interact!(beam_gpu, TM)
        interact!(beam_gpu, sc_lens)
        interact!(beam_gpu, invTM)
    end
end
"""




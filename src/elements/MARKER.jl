
export Marker, marker
export marker_sig_matrices, marker_sig_averages
import ..WSTrack: BeamElement, BeamGPU

struct Marker <: BeamElement
    name::String
    sig11::Vector{Float64}
    sig33::Vector{Float64}
    emix2::Vector{Float64}
    emiy2::Vector{Float64}
    coords_in::Vector{Vector{SVector{6,Float64}}}
end

function marker(name::String; sig11=Float64[], sig33=Float64[], emix2=Float64[], emiy2=Float64[], coords_in=Vector{Vector{Float64}}())
    Marker(name, sig11, sig33, emix2, emiy2, coords_in)
end

function add_sig!(m::Marker, sig11_val, sig33_val, emix2_val, emiy2_val)
    push!(m.sig11, sig11_val)
    push!(m.sig33, sig33_val)
    push!(m.emix2, emix2_val)
    push!(m.emiy2, emiy2_val)
end

function interact!(beam_gpu::BeamGPU{T}, m::Marker) where {T}
    _, cov = covariance(beam_gpu)
    sig11 = cov[1,1]
    sig33 = cov[3,3]
    emix2 = cov[1,1] * cov[2,2]-cov[1,2]^2  # emittance in x
    emiy2 = cov[3,3] * cov[4,4]-cov[3,4]^2 # emittance in y

    add_sig!(m, sig11, sig33, emix2, emiy2)
    
    coords_cpu = Array(beam_gpu.coords)  # Vector{SVector{6,Float64}}
    push!(m.coords_in, deepcopy(coords_cpu))
    return nothing
end

export marker_sig_matrices, marker_sig_averages
function marker_sig_matrices(markers::AbstractVector{<:Marker})
    nmarkers = length(markers)
    if nmarkers == 0
        return Matrix{Float64}(undef, 0, 0), Matrix{Float64}(undef, 0, 0)
    end

    nturns = length(markers[1].sig11)
    sig11_mat = Matrix{Float64}(undef, nmarkers, nturns)
    sig33_mat = Matrix{Float64}(undef, nmarkers, nturns)

    for (i, m) in enumerate(markers)
        length(m.sig11) == nturns || error("All markers must have the same number of stored sig11 values.")
        length(m.sig33) == nturns || error("All markers must have the same number of stored sig33 values.")
        @inbounds sig11_mat[i, :] = m.sig11
        @inbounds sig33_mat[i, :] = m.sig33
    end

    return sig11_mat, sig33_mat
end


function marker_sig_averages(markers::AbstractVector{<:Marker})
    sig11_mat, sig33_mat = marker_sig_matrices(markers)

    nmarkers, nturns = size(sig11_mat)
    if nturns == 0
        return fill(NaN, nmarkers), fill(NaN, nmarkers)
    end

    avg_sx = vec(sum(sqrt.(sig11_mat), dims=2) ./ nturns)
    avg_sy = vec(sum(sqrt.(sig33_mat), dims=2) ./ nturns)
        
    return avg_sx, avg_sy
end




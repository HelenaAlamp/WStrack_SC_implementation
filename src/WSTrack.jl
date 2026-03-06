module WSTrack

using StaticArrays
using Random, Distributions, PDMats
using SpecialFunctions
using CUDA
using Printf
using DelimitedFiles
using DataInterpolations
using FastGaussQuadrature
using FFTW

const GLOBAL_BLOCK_SIZE = 256
const CGAMMA =	8.846273768691263e-5
const m_e = 0.51099895069e6
const m_p = 938.27208816e6

const __RE = 2.8179403205e-15 # classical electron radius
const RAD_CONST_E = 2.0/3.0*__RE
const RAD_CONST_P = RAD_CONST_E * m_e/m_p

export interact!

export BeamElement
abstract type BeamElement end

#use_exact_beti = true

include("utils/utils.jl")
include("beam/beam.jl")
include("diagnosis/diagnosis.jl")
include("linearlattice/linearlattice.jl")
include("nonlinearlattice/nonlinearlattice.jl")
include("intrabeam_scattering/intrabeam_scattering.jl")

include("nonlinearlattice/rfcavity_map.jl")

#include("nonlinearlattice/sc_25D_NOTsympl.jl")
#include("nonlinearlattice/sc_25Dsympl.jl") # ccal in cpu - not fast
#include("nonlinearlattice/2.0_sc_25Dsympl_GPU.jl") #old version

include("nonlinearlattice/2.0_SMOOTH_sc_25sympl_GPU.jl") #new version with smooth and not

include("/home/alampres/WSTrack.jl-main/src/elements/elements.jl")

include("/home/alampres/WSTrack.jl-main/src/utils/check_fin_par.jl")

include("/home/alampres/WSTrack.jl-main/test/final_hsr.jl")  #hsr lattice March 5

end

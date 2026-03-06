include("distribution/distribution.jl")

export Beam
export BeamGPU


# q: charge of a macro particle (e0)
# m: mass of a macro particle (eV)
# p0: momentum of a reference macro particle (eV/C)
# coords: ( x, px/P0, y, py/P0, z, (p-P0)/P0 ) x, y, z (m)
struct Beam{T}
  nmp::Int
  np2nmp::T
  q::T
  m0::T
  m::T
  p0::T
  coords::Vector{Coord{T}}

  gamma::Float64
  beta::Float64
  r0::Float64
  num_particle::Float64
  perv::Float64
  energy::Float64

end

function Beam(;sp::ChargedSpecie{T}, num_particle::T, energy::T, num_macro_particle::Int, dist::Distribution{T}) where {T}
  np2nmp = num_particle/num_macro_particle
  q = np2nmp*sp.q
  m0 = sp.m
  m = np2nmp*sp.m
  p0 = np2nmp*sqrt(energy^2 - sp.m^2)
  coords = dist(num_macro_particle)

  eps0 = 8.854187817e-12
  q0 = 1.602176634e-19
  gamma = energy / sp.m
  beta = sqrt(1-1/gamma^2)
  r0 = q0/4/pi/eps0/sp.m #c  = 2.99792458e8
  perv = 2*r0/beta^2/gamma^3*num_particle
  
  #return Beam(num_macro_particle, np2nmp, q, m, p0, coords)
  return Beam(num_macro_particle, np2nmp, q, m0, m, p0, coords, gamma, beta, r0, num_particle, perv, energy)
end


struct BeamGPU{T}
  nmp::Int
  np2nmp::T
  q::T
  m0::T
  m::T
  p0::T
  coords::CuVector{Coord{T}}

  gamma::Float64
  beta::Float64
  r0::Float64
  num_particle::Float64 
  perv::Float64
  energy::Float64
  lost::CuVector{Int32}

end

function BeamGPU(beam::Beam{T}) where {T}
  nmp = beam.nmp
  np2nmp = beam.np2nmp
  q = beam.q
  m0 = sp.m
  m = beam.m
  p0 = beam.p0
  coords = beam.coords

  eps0 = 8.854187817e-12
  q0 = 1.602176634e-19
  gamma = energy / sp.m
  beta = sqrt(1-1/gamma^2)
  r0 = q0/4/pi/eps0/sp.m #c  = 2.99792458e8
  perv = 2*r0/beta^2/gamma^3*num_particle
  lost = beam.lost
  
  return BeamGPU(nmp, np2nmp, q, m0, m, p0, CuArray(coords), gamma, beta, r0, num_particle, perv, energy, lost)
end

function BeamGPU(;sp::ChargedSpecie{T}, num_particle::T, energy::T, num_macro_particle::Int, dist::Distribution{T}) where {T}
  np2nmp = num_particle/num_macro_particle
  q = np2nmp*sp.q
  m0 = sp.m
  m = np2nmp*sp.m
  p0 = np2nmp*sqrt(energy^2 - sp.m^2)
  coords = CuArray(dist(num_macro_particle))

  eps0 = 8.854187817e-12
  q0 = 1.602176634e-19
  gamma = energy / sp.m
  beta = sqrt(1-1/gamma^2)
  r0 = q0/4/pi/eps0/sp.m #c  = 2.99792458e8
  perv = 2*r0/beta^2/gamma^3*num_particle
  lost = CUDA.zeros(Int32, num_macro_particle)
  
  return BeamGPU(num_macro_particle, np2nmp, q, m0, m, p0, coords, gamma, beta, r0, num_particle, perv, energy, lost)
end
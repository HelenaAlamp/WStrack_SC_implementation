using Revise
using Test
using StaticArrays
using CUDA
using WSTrack
using ProgressMeter
using DelimitedFiles
using Statistics
using Plots
using BenchmarkTools
using Serialization
using FFTW
theme(:ggplot2)


CUDA.device!(1)
println("Current device: ", CUDA.device())


begin
    nmpar = 1000 #102400
    nturns = 10000
    rec_turn = 10000

    particles_turns_SC = zeros(Float64, nmpar, 6, rec_turn)
    cov_turns = zeros(Float64, 6, 6, nturns)  # To track covariance at each turn

    lumin = 0.0
    beam_gpu = BeamGPU(
                sp=PROTON, 
                num_particle=0.6881e11, 
                energy=275.0e9, 
                num_macro_particle=nmpar, 
                dist=Gaussian(emmx=11.3e-9, emmy=1.0e-9, emmz=4.0335947e-5, betx=0.8, bety=0.07, betz=89.558))
                #emmz = 3.7e-2*2.99792458e8/beam_gpu.beta/beam_gpu.energy

    # crate beam-beam kick beam element (electron beam)
    emmx = 20e-9
    emmy = 1.3e-9
    betx = 0.45
    bety = 0.056

    # try also StrongBeamCoupled4D
    """
    sb = StrongBeamDecoupled(np=1.7203e11, sp=ELECTRON,
        sigx=sqrt(emmx*betx), sigpx=sqrt(emmx/betx), sigy=sqrt(emmy*bety), sigpy=sqrt(emmy/bety), sigz=0.7e-2,
        nslice=1, cross_angle=25e-3, f_crab=200.0e6)


    mainRF = AccelCavity(591e6, 15.8e6, 7560, pi) #591e6, 15.8e6, 7560, pi
    αc=1.5e-3
    lmap = LongitudinalRFMap(αc, mainRF)
    
    nmp, cov = covariance(beam_gpu)


        # define crab cavity elements
    ccstrength = -0.0003876287347981857
    cc1 = CrabCavity(f=200.0e6, kick_strength= ccstrength, strength_factors=SVector(4.0/3.0, -1.0/3.0), phi=0.0)
    cc2 = CrabCavity(f=200.0e6, kick_strength= ccstrength, strength_factors=SVector(4.0/3.0, -1.0/3.0), phi=0.0)


    # define two transfermap elements between ip and crab cavity
    backward = @SMatrix [0 -32.2490309931942 0 0 0 0;
                0.031008683647302117 0 0 0 0 0;
                    0 0 1 0 0 0;
                    0 0 0 1 0 0;
                    0 0 0 0 1 0;
                    0 0 0 0 0 1;]


    forward = @SMatrix [0 32.2490309931942 0 0 0 0;
                -0.031008683647302117 0 0 0 0 0;
                    0 0 1 0 0 0;
                    0 0 0 1 0 0;
                    0 0 0 0 1 0;
                    0 0 0 0 0 1;]

    b = @SVector [0.0, 0.0, 0.0, 0.0, 0.0, 0.0]

    ccip_backward = LinearMap(backward, b)
    ccip_forward = LinearMap(forward, b)"""

end


ring_mark = hsr_mark()

###################################
#interact pre-calculating sx,sy ###

@time begin
    println("Start tracking")
    prog = Progress(500)
    for i in 1:500
        interact_pre!(beam_gpu, ring_mark) #interact_pre!>> free sig11, sig33 to store in markers

        """interact!(beam_gpu, ccip_backward)
        interact!(beam_gpu, cc1)
        interact!(beam_gpu, ccip_forward)
        lumin = interact!(beam_gpu, sb)
        interact!(beam_gpu, ccip_forward)
        interact!(beam_gpu, cc2)
        interact!(beam_gpu, ccip_backward)"""

        next!(prog)
    end
end


#####################################################

begin
    # in cpu memory
    coords_cpu = Array(beam_gpu.coords)  # converts CuArray{SVector{6,Float64}} → Vector{SVector{6,Float64}}

    x = [p[1] for p in coords_cpu]
    px = [p[2] for p in coords_cpu]
    y = [p[3] for p in coords_cpu]
    py = [p[4] for p in coords_cpu]
    z = [p[5] for p in coords_cpu]
    pz = [p[6] for p in coords_cpu]
end


plot(Array(beam_gpu.lost), markersize=1, alpha=0.5, xlabel="Particle index")


scatter(x, px; markersize=1, alpha=0.5, xlabel="x [m]", ylabel="px")
scatter(y, py; markersize=1, alpha=0.5, xlabel="y [m]", ylabel="py")
scatter(z, pz; markersize=1, alpha=0.5, xlabel="z [m]", ylabel="δz")
scatter(x, y; markersize=1, alpha=0.5, xlabel="x [m]", ylabel="y [m]")

plot(sqrt.(cov_turns[1, 1, :]), markersize=2, alpha=0.5, xlabel="turns", ylabel="sig11", title="Beam size evolution")
plot(sqrt.(cov_turns[3, 3, :]), markersize=2, alpha=0.5, xlabel="turns", ylabel="sig33", title="Beam size evolution")
plot(sqrt.(cov_turns[5, 5, :]), markersize=2, alpha=0.5, xlabel="turns", ylabel="sig55", title="Beam size evolution")

nmp, cov = covariance(beam_gpu)

sig11 = sqrt(cov[1,1])
sig33 = sqrt(cov[3,3])
sig55 = sqrt(cov[5,5])

emix = sqrt(cov[1,1] * cov[2,2]-cov[1,2]^2)  # emittance in x
emiy = sqrt(cov[3,3] * cov[4,4]-cov[3,4]^2)  # emittance in y

det = cov[1,1]*cov[2,2] - cov[1,2]^2
ratio = cov[1,2]^2 / (cov[1,1]*cov[2,2])


markers = [elem for elem in ring.elements if isa(elem, Marker)]

#sig11_mat, sig33_mat = marker_sig_matrices(markers)
println("sig11_mat shape: $(size(sig11_mat))  = (n_markers × n_turns)")
println("sig33_mat shape: $(size(sig33_mat))  = (n_markers × n_turns)")

# record and evaluate averages
avg_sx, avg_sy = marker_sig_averages(markers)

# save results to files
marker_names = [m.name for m in markers]
avg_data = hcat(marker_names, avg_sx, avg_sy)
#writedlm("marker_sig_averages.txt", avg_data)

# access individual marker data directly
    """println("\n=== Example: Individual Marker Data ===")
mark1 = markers[1]
println("Marker: $(mark1.name)")
println("Number of turns recorded: $(length(mark1.sig11))")
println("sig11 turn-by-turn: $(mark1.sig11)")"""


# start tracking with interact! to fill marker sig11, sig33
ring = hsr_mark(avg_sx, avg_sy, 1.0)
@time begin
    println("Start tracking")
    prog = Progress(nturns)
    for i in 1:nturns
        interact!(beam_gpu, ring)

        """interact!(beam_gpu, ccip_backward)
        interact!(beam_gpu, cc1)
        interact!(beam_gpu, ccip_forward)
        lumin = interact!(beam_gpu, sb)
        interact!(beam_gpu, ccip_forward)
        interact!(beam_gpu, cc2)
        interact!(beam_gpu, ccip_backward)"""
        
        coords_cpu = Array(beam_gpu.coords)
        particles_turns_SC[:, :, i] = [coords_cpu[j][k] for j=1:nmpar, k=1:6]

        nmp, cov = covariance(beam_gpu)
        cov_turns[:, :, i] = cov

        next!(prog)
    end
end



begin
    # in cpu memory
    coords_cpu = Array(beam_gpu.coords)  # converts CuArray{SVector{6,Float64}} → Vector{SVector{6,Float64}}

    x = [p[1] for p in coords_cpu]
    px = [p[2] for p in coords_cpu]
    y = [p[3] for p in coords_cpu]
    py = [p[4] for p in coords_cpu]
    z = [p[5] for p in coords_cpu]
    pz = [p[6] for p in coords_cpu]
end


plot(Array(beam_gpu.lost), markersize=1, alpha=0.5, xlabel="Particle index")


scatter(x, px; markersize=1, alpha=0.5, xlabel="x [m]", ylabel="px")
scatter(y, py; markersize=1, alpha=0.5, xlabel="y [m]", ylabel="py")
scatter(z, pz; markersize=1, alpha=0.5, xlabel="z [m]", ylabel="δz")
scatter(x, y; markersize=1, alpha=0.5, xlabel="x [m]", ylabel="y [m]")

plot(sqrt.(cov_turns[1, 1, :]), markersize=2, alpha=0.5, xlabel="turns", ylabel="sig11", title="Beam size evolution")
plot(sqrt.(cov_turns[3, 3, :]), markersize=2, alpha=0.5, xlabel="turns", ylabel="sig33", title="Beam size evolution")
plot(sqrt.(cov_turns[5, 5, :]), markersize=2, alpha=0.5, xlabel="turns", ylabel="sig55", title="Beam size evolution")

nmp, cov = covariance(beam_gpu)

sig11 = sqrt(cov[1,1])
sig33 = sqrt(cov[3,3])
sig55 = sqrt(cov[5,5])

emix = sqrt(cov[1,1] * cov[2,2]-cov[1,2]^2)
emiy = sqrt(cov[3,3] * cov[4,4]-cov[3,4]^2)

det = cov[1,1]*cov[2,2] - cov[1,2]^2
ratio = cov[1,2]^2 / (cov[1,1]*cov[2,2])

######### tune diagram #########
using PyCall
@pyimport NAFFlib


half = rec_turn ÷ 2
half = 8000
half = 500

tunex_1=NAFFlib.multiparticle_tunes(particles_turns_SC[:, 1, 1:half])
tunex_2=NAFFlib.multiparticle_tunes(particles_turns_SC[:, 1, half:end])
tuney_1=NAFFlib.multiparticle_tunes(particles_turns_SC[:, 3, 1:half])
tuney_2=NAFFlib.multiparticle_tunes(particles_turns_SC[:, 3, half:end])

diff_tunex = sqrt.((tunex_1 .- tunex_2).^2  .+ (tuney_1 .- tuney_2).^2 )

maximum(diff_tunex)

scatter(tunex_1, tuney_1, marker_z = log10.(diff_tunex .+ 1e-15), markersize = 1,  color = :jet, clim=(-8,-2), colorbar = true, 
aspect_ratio=:equal, legend=:topleft, xlabel="Horizontal Tune", ylabel= "Vertical Tune", dpi=300, xlim=(0.152, 0.164), ylim=(0.155, 0.162))

    #size=(600,500)#, xlim=(0.228, 0.243), ylim=(0.21, 0.225), xlabel="Horizontal Tune", ylabel="Vertical Tune", label="something", dpi=300)


maximum(tunex_1)-minimum(tunex_1)
maximum(tuney_1)-minimum(tuney_1)

data = hcat(tunex_1, tuney_1, diff_tunex)   # combine as columns
writedlm("tune_onlylattice_WSTrack_zmod.txt", data)



idx_off = findall(tunex_1 .< 0.04)
idx_off_rnd = rand(idx_off, 8)
scatter(particles_turns_SC[idx_off_rnd, 1, 1:1000]', particles_turns_SC[idx_off_rnd, 2, 1:1000]', markersize=1, alpha=0.5, xlabel="x", ylabel="px", title="Particles with low horizontal tune")

idx_on = findall(tunex_1 .> 0.12)
idx_on_rnd = rand(idx_on, 8)
scatter(particles_turns_SC[idx_on_rnd, 1, 1:1000]', particles_turns_SC[idx_on_rnd, 2, 1:1000]', markersize=1, alpha=0.5, xlabel="x", ylabel="px", title="Particles with higher horizontal tune")



serialize("particles_turns_SC_10kpart_10kturns.jls", particles_turns_SC)


 

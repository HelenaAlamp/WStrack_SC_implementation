using Serialization
#particles_turns_SC = deserialize("particles_turns_SC_10kpart_10kturns.jls")
particles_turns_SC = deserialize("particles_turns_SC_1kpart_1kturns.jls")

##### FFT #####

fftx=fft(@view cov_turns[1, 1, 501:end]) # N/2 + 1 to N/2
ffty=fft(@view cov_turns[3, 3, 501:end])
fftz=fft(@view cov_turns[5, 5, 501:end])
fftf=fftfreq(500, 1.0)

turns = 1000
plot(@view(fftf[1:turns÷2]), abs.(@view fftx[1:turns÷2]),  legendfontsize = 15, xlabel=L"tune", label = "centroid_x") #xlim=(0.02,0.035),
plot(@view(fftf[1:turns÷2]), abs.(@view ffty[1:turns÷2]),  legendfontsize = 15, xlabel=L"tune", label = "centroid_y") #xlim=(0.01,0.025),



### peaks from NAFFlib off set tune particles ###
#Q, A = NAFFlib.get_tunes(x, N, order, interpolation)
Qx, Ax, Bx = NAFFlib.get_tunes(particles_turns_SC[2, 1, 800:900], 2)
Qx1, Ax1, Bx1 = NAFFlib.get_tunes(particles_turns_SC[2, 1, 901:1000], 2)
scatter(Qx, abs.(Ax), xlabel="Horizontal Tune", ylabel= "Amplitude", label = "x - I group", legendfontsize = 10)
#scatter!(Qx1, abs.(Ax1), label = L"$x$ - II group", legendfontsize = 10)


Qy, Ay, By = NAFFlib.get_tunes(particles_turns_SC[2, 3, 800:900], 2)
Qy1, Ay1, By1 = NAFFlib.get_tunes(particles_turns_SC[2, 3, 901:1000], 2)
scatter(Qy, abs.(Ay), xlabel="Vertical Tune", ylabel= "Amplitude", label = "y - I group", legendfontsize = 10)
#scatter!(Qy1, abs.(Ay1), label = "y - II group", legendfontsize = 10)



### peaks from NAFFlib on set tune particles ###
#Q, A = NAFFlib.get_tunes(x, N, order, interpolation)
Qx, Ax, Bx = NAFFlib.get_tunes(particles_turns_SC[3, 1, 800:900], 2)
Qx1, Ax1, Bx1 = NAFFlib.get_tunes(particles_turns_SC[3, 1, 901:1000], 2)
scatter(Qx, abs.(Ax), xlabel="Horizontal Tune", ylabel= "Amplitude", label = "x - I group", legendfontsize = 10)
#scatter!(Qx1, abs.(Ax1), label = L"$x$ - II group", legendfontsize = 10)


Qy, Ay, By = NAFFlib.get_tunes(particles_turns_SC[3, 3, 800:900], 2)
Qy1, Ay1, By1 = NAFFlib.get_tunes(particles_turns_SC[3, 3, 901:1000], 2)
scatter(Qy, abs.(Ay), xlabel="Vertical Tune", ylabel= "Amplitude", label = "y - I group", legendfontsize = 10)
#scatter!(Qy1, abs.(Ay1), label = "y - II group", legendfontsize = 10)



######## fft single particle ####### off set tune particle
fftx_off=fft(@view particles_turns_SC[2, 1, 1:500]) # N/2 + 1 to N/2
fftx1_off=fft(@view particles_turns_SC[2, 1, 501:1000])

ffty_off=fft(@view particles_turns_SC[2, 3, 1:500])
ffty1_off=fft(@view particles_turns_SC[2, 3, 501:1000])

fftz_off=fft(@view particles_turns_SC[2, 5, 1:500])
fftz1_off=fft(@view particles_turns_SC[2, 5, 501:1000])

fftf=fftfreq(1000, 1.0)

plot(@view(fftf[1:100]), abs.(@view fftx_off[1:100]), legendfontsize = 5, xlabel="tune", label = "x - I group offset tune")
plot(@view(fftf[1:100]), abs.(@view fftx1_off[1:100]), legendfontsize = 5, xlabel="tune", label = "x - II group offset tune")
plot(@view(fftf[1:100]), abs.(@view ffty_off[1:100]), legendfontsize = 5, xlabel="tune", label = "y - I group offset tune")
plot(@view(fftf[1:100]), abs.(@view ffty1_off[1:100]), legendfontsize = 5, xlabel="tune", label = "y - II group offset tune")
plot(@view(fftf[1:100]), abs.(@view fftz_off[1:100]), legendfontsize = 5, xlabel="tune", label = "z - I group offset tune")
plot(@view(fftf[1:100]), abs.(@view fftz1_off[1:100]), legendfontsize = 5, xlabel="tune", label = "z - II group offset tune")

######## fft single particle ####### on set tune particle
fftx_on=fft(@view particles_turns_SC[3, 1, 1:500]) # N/2 + 1 to N/2
fftx1_on=fft(@view particles_turns_SC[3, 1, 501:1000])

ffty_on=fft(@view particles_turns_SC[3, 3, 1:500])
ffty1_on=fft(@view particles_turns_SC[3, 3, 501:1000])
fftz_on=fft(@view particles_turns_SC[3, 5, 1:500])
fftz1_on=fft(@view particles_turns_SC[3, 5, 501:1000])

plot!(@view(fftf[1:100]), abs.(@view fftx_on[1:100]), legendfontsize = 5, xlabel="tune", label = "x - I group on set tune")
plot!(@view(fftf[1:100]), abs.(@view fftx1_on[1:100]), legendfontsize = 5, xlabel="tune", label = "x - II group on set tune")
plot!(@view(fftf[1:100]), abs.(@view ffty_on[1:100]), legendfontsize = 5, xlabel="tune", label = "y - I group on set tune")
plot!(@view(fftf[1:100]), abs.(@view ffty1_on[1:100]), legendfontsize = 5, xlabel="tune", label = "y - II group on set tune")
plot!(@view(fftf[1:100]), abs.(@view fftz_on[1:100]), legendfontsize = 5, xlabel="tune", label = "z - I group on set tune")
plot!(@view(fftf[1:100]), abs.(@view fftz1_on[1:100]), legendfontsize = 5, xlabel="tune", label = "z - II group on set tune")

############## NAFFlib get tunes on single particle + filter ##############

particles_turns_SC = deserialize("particles_turns_SC.jls")

using PyCall
@pyimport NAFFlib

n_particles = size(particles_turns_SC, 1)
Nt = size(particles_turns_SC, 3)
half = Nt ÷ 2
order = 3              # compute several harmonics
#interpolation = true

Qx_1_filtered = zeros(n_particles)
Qy_1_filtered = zeros(n_particles)
Qx_2_filtered = zeros(n_particles)
Qy_2_filtered = zeros(n_particles)

Qx1 = zeros(n_particles,2)
Qx2 = zeros(n_particles,2)
Ax1 = zeros(n_particles,2)
Ax2 = zeros(n_particles,2)

Threads.nthreads() = 4

#for (idx, i) in enumerate(sidx) #n_particles
#Threads.@threads for (idx, i) in enumerate(sidx) #n_particles

#Threads.@threads for i in 1:n_particles
for i in 1:n_particles
    println("Processing particle: $i") 

    Qx1, Ax1, Bx1 = NAFFlib.get_tunes(particles_turns_SC[i, 1, 1:half], 2)

    Qx2, Ax2, Bx2 = NAFFlib.get_tunes(particles_turns_SC[i, 1, half:end], 2)

    # compute amplitudes
    Ampx_1 = sqrt.(abs2.(Ax1))  # .+ abs2.(Bx1))
    Ampx_2 = sqrt.(abs2.(Ax2))  # .+ abs2.(Bx2))

    # find index of largest amplitude
    idx_max_1 = argmax(Ampx_1)
    idx_max_2 = argmax(Ampx_2)

    ### filtering: if the dominant tune is below 0.15, take the next one, but the next one may be still below 0.15
""""
    if Qx1[idx_max_1] >= 0.15
        Qx_1_filtered[i] = Qx1[idx_max_1]
    else
        Qx1_f = deleteat!(copy(Qx1), idx_max_1)
        Ampx_1_f = deleteat!(copy(Ampx_1), idx_max_1)
        idx_next_1 = argmax(Ampx_1_f)
        Qx_1_filtered[i] = Qx1_f[idx_next_1]
    end


    if Qx2[idx_max_2] >= 0.15
        Qx_2_filtered[i] = Qx2[idx_max_2]
    else
        
        Qx2_f = deleteat!(copy(Qx2), idx_max_2)
        Ampx_2_f = deleteat!(copy(Ampx_2), idx_max_2)
        idx_next_2 = argmax(Ampx_2_f)
        Qx_2_filtered[i] = Qx2_f[idx_next_2]
    end
    """
    #println("Finished particle: $i with Qx_1 = $(Qx_1_filtered[i]) and Qx_2 = $(Qx_2_filtered[i])")
    
    
    ### ennd filtering: if the dominant tune is below 0.15, take the next one, but the next one may be still below 0.15
    
    ### start finds all indices where the horizontal tune is above 0.15, then among those indices, it finds the one with the largest amplitude and takes that tune. 
    ### If no tunes are above 0.15, it assigns NaN to indicate an invalid or missing tune.
    
    valid_idx_1 = findall(Qx1 .> 0.15)

    if !isempty(valid_idx_1)
        idx_best = valid_idx_1[argmax(Ampx_1[valid_idx_1])]
        Qx_1_filtered[i] = Qx1[idx_best]
    else
        Qx_1_filtered[i] = NaN  # or move to some default value?? 
    end

    valid_idx_2 = findall(Qx2 .> 0.15)

    if !isempty(valid_idx_2)
        idx_best = valid_idx_2[argmax(Ampx_2[valid_idx_2])]
        Qx_2_filtered[i] = Qx2[idx_best]
    else
        Qx_2_filtered[i] = NaN
    end

end



Qy_1=NAFFlib.multiparticle_tunes(particles_turns_SC[:, 3, 1:half])
Qy_2=NAFFlib.multiparticle_tunes(particles_turns_SC[:, 3, half:end])

diff_tunex = sqrt.((Qx_1_filtered .- Qx_2_filtered).^2 .+ (Qy_1 .- Qy_2).^2)



scatter(Qx_1_filtered, Qy_1, marker_z = log10.(diff_tunex .+ 1e-15), markersize = 1,  color = :jet, clim=(-8,-2), colorbar = true, 
        aspect_ratio=:equal, legend=:topleft, xlabel="Horizontal Tune", ylabel= "Vertical Tune", dpi=300)#, xlim=(0.225, 0.245), ylim=(0.21, 0.224))





data_tune_filt = hcat(Qx_1_filtered, Qy_1, diff_tunex)
writedlm("filtered_.txt", data_tune_filt)





#############################################################################
#############################################################################
#SUBTACTIG THE SIGNAL

using PyCall
@pyimport NAFFlib

n_particles, N = size(particles_turns_SC, 1), size(particles_turns_SC, 3)
half = N ÷ 2
order = 1              # we only need the dominant harmonic
interpolation = true

Qx_second = zeros(n_particles)
Qy_second = zeros(n_particles)


turns = collect(0:N-1)

for i in 1:n_particles

    signal = particles_turns_SC[i, 1, :]  # x signal for the first half of the turns
    signaly = particles_turns_SC[i, 3, :]

    # --- First NAFF: dominant frequency ---
    Qx, Ax, Bx = NAFFlib.get_tunes(signal, 2)
    Qy, Ay, By = NAFFlib.get_tunes(signaly, 2)

    Q1 = Qx[1]
    A1 = Ax[1]
    B1 = Bx[1]

    Q1y = Qy[1]
    A1y = Ay[1]
    B1y = By[1]

    # --- Reconstruct dominant harmonic ---
    dominant = A1 .* cos.(2π * Q1 .* turns) .+
               B1 .* sin.(2π * Q1 .* turns)

    dominant_y = A1y .* cos.(2π * Q1y .* turns) .+
                 B1y .* sin.(2π * Q1y .* turns)

    # --- Subtract it ---
    residual = signal .- dominant
    residual_y = signaly .- dominant_y

    # --- Second NAFF on residual ---
    Q2, A2, B2 = NAFFlib.get_tunes(residual, 2)
    Q2y, A2y, B2y = NAFFlib.get_tunes(residual_y, 2)

    Qx_second[i] = Q2[1]
    Qy_second[i] = Q2y[1]
end


scatter(Qx_second, Qy_second,
        markerstrokewidth=0,
        markersize=3,
        xlabel="Qx",
        ylabel="Qy",
        title="Tune footprint (dominant removed)")
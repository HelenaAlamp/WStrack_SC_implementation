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
using Printf

CUDA.device!(1)
println("Current device: ", CUDA.device()) #print gpu che stai usando


nmpar = 1
nturns = 1 # set the number of turns you want to track

seq = hsr_final()

#seq = hsr_fromJT()

element_labels = [hasproperty(e, :name) ? String(getfield(e, :name)) : string(typeof(e)) for e in seq.elements]

beam = BeamGPU(
            sp=PROTON, 
            num_particle=0.6881e11, 
            energy=275.0e9,
            num_macro_particle=nmpar,
            dist=Gaussian(emmx=11.3e-9, emmy=1.0e-9, emmz=4.0335947307965984e-5, betx=0.8, bety=0.07, betz=89.558))

# start all macroparticles from a specific phase-space point
beam.coords .= Ref(Coord{Float64}(1e-5, 0.0, 1e-5, 0.0, 0.0, 0.0))

nelems = length(seq.elements)
phases = zeros(nelems, 6, nturns)


idx = Ref(0)
for turn in 1:nturns
    idx[] = 0
    recorder = (b, i, elem) -> begin
        idx[] += 1
        phases[idx[], :, turn] .= Array(b.coords)[1]  # copy particle coords after element i
    end

    interact_rec!(beam, seq; recorder=recorder)
end

function write_per_element_phase_space(path, data, num_turns)
    open(path, "w") do io
        write(io, "turn\telement\telem_type\tx\tpx\ty\tpy\tz\tdelta\n")
        @inbounds for turn in 1:num_turns
            for el in 1:size(data, 1)
                x, px, y, py, z, d = data[el, 1, turn], data[el, 2, turn], data[el, 3, turn], data[el, 4, turn], data[el, 5, turn], data[el, 6, turn]
                @printf(io, "%d\t%d\t%s\t%.8e\t%.8e\t%.8e\t%.8e\t%.8e\t%.8e\n", turn, el, element_labels[el], x, px, y, py, z, d)
            end
        end
    end
end

output_path = joinpath(pwd(), "phase_space_per_element.txt")
write_per_element_phase_space(output_path, phases, nturns)



# after first element
x  = phases[1, 1, 1]
px = phases[1, 2, 1]
y  = phases[1, 3, 1]
py = phases[1, 4, 1]
z = phases[1, 5, 1]
pz = phases[1, 6, 1]


scatter([y], [py],
    xlabel="y [m]",
    ylabel="p_y [rad]",
    markersize=3,
    legend=false,
    title="y–p_y after element 1 (turn 1)")





function compare_phase_space_files(path_a, path_b; atol=1e-10, rtol=0.0, max_print=10, diff_out_path=nothing)
    parse_line(line) = begin
        f = split(chomp(line), '\t')
        length(f) == 9 || error("bad line length: $(length(f))")
        (; turn=parse(Int, f[1]), elem=parse(Int, f[2]), etype=f[3],
         x=parse(Float64, f[4]), px=parse(Float64, f[5]), y=parse(Float64, f[6]),
         py=parse(Float64, f[7]), z=parse(Float64, f[8]), d=parse(Float64, f[9]))
    end

    lines_a = collect(Iterators.drop(eachline(path_a), 1))
    lines_b = collect(Iterators.drop(eachline(path_b), 1))
    length(lines_a) == length(lines_b) || error("row count mismatch: $(length(lines_a)) vs $(length(lines_b))")

    mismatches = Int[]
    maxdiff = Dict(:x=>0.0, :px=>0.0, :y=>0.0, :py=>0.0, :z=>0.0, :d=>0.0)
    maxreldiff = Dict(:x=>0.0, :px=>0.0, :y=>0.0, :py=>0.0, :z=>0.0, :d=>0.0)

    # allow either a scalar or per-column absolute/relative tolerances
    default_atol = Dict(:x=>1e-4, :px=>1e-5, :y=>1e-4, :py=>1e-5, :z=>1e-4, :d=>1e-5)
    default_rtol = Dict(:x=>0.0, :px=>0.0, :y=>0.0, :py=>0.0, :z=>0.0, :d=>0.0)
    col_atol = isa(atol, Number) ? Dict(k=>atol for k in keys(default_atol)) : merge(default_atol, atol)
    col_rtol = isa(rtol, Number) ? Dict(k=>rtol for k in keys(default_rtol)) : merge(default_rtol, rtol)
    eps_rel = eps(Float64)

    diffile = diff_out_path === nothing ? nothing : open(diff_out_path, "w")
    if diffile !== nothing
        write(diffile, "turn\telement\telem_type\tdx\tdpx\tdy\tdpy\tdz\tddelta\tdx_rel\tdpx_rel\tdy_rel\tdpy_rel\tdz_rel\tddelta_rel\n")
    end

    for (i, (la, lb)) in enumerate(zip(lines_a, lines_b))
        a = parse_line(la)
        b = parse_line(lb)
        dx = a.x - b.x
        dpx = a.px - b.px
        dy = a.y - b.y
        dpy = a.py - b.py
        dz = a.z - b.z
        dd = a.d - b.d
        diffs = Dict(
            :x => abs(dx),
            :px => abs(dpx),
            :y => abs(dy),
            :py => abs(dpy),
            :z => abs(dz),
            :d => abs(dd),
        )

        rel_scale = Dict(
            :x => max(max(abs(a.x), abs(b.x)), eps_rel),
            :px => max(max(abs(a.px), abs(b.px)), eps_rel),
            :y => max(max(abs(a.y), abs(b.y)), eps_rel),
            :py => max(max(abs(a.py), abs(b.py)), eps_rel),
            :z => max(max(abs(a.z), abs(b.z)), eps_rel),
            :d => max(max(abs(a.d), abs(b.d)), eps_rel),
        )
        rel_diffs = Dict(k => diffs[k] / rel_scale[k] for k in keys(diffs))

        if diffile !== nothing
            @printf(diffile, "%d\t%d\t%s\t%.8e\t%.8e\t%.8e\t%.8e\t%.8e\t%.8e\t%.8e\t%.8e\t%.8e\t%.8e\t%.8e\t%.8e\n",
                a.turn, a.elem, a.etype,
                dx, dpx, dy, dpy, dz, dd,
                rel_diffs[:x], rel_diffs[:px], rel_diffs[:y], rel_diffs[:py], rel_diffs[:z], rel_diffs[:d])
        end

        for (k, v) in diffs
            if v > maxdiff[k]
                maxdiff[k] = v
            end
            if rel_diffs[k] > maxreldiff[k]
                maxreldiff[k] = rel_diffs[k]
            end
            if v > col_atol[k] + col_rtol[k] * rel_scale[k]
                push!(mismatches, i)
            end
        end
    end

    if diffile !== nothing
        close(diffile)
    end

    unique_mis = unique(mismatches)
    println("Compared $(length(lines_a)) rows")
    println("Max abs diff: x=$(maxdiff[:x]), px=$(maxdiff[:px]), y=$(maxdiff[:y]), py=$(maxdiff[:py]), z=$(maxdiff[:z]), d=$(maxdiff[:d])")
    println("Max rel diff: x=$(maxreldiff[:x]), px=$(maxreldiff[:px]), y=$(maxreldiff[:y]), py=$(maxreldiff[:py]), z=$(maxreldiff[:z]), d=$(maxreldiff[:d])")
    println("Rows with mismatches > atol + rtol*scale: $(length(unique_mis))")
    for i in Iterators.take(unique_mis, max_print)
        println("  row $(i): turn/elem mismatch or diff exceeded tolerance")
    end
    if length(unique_mis) > max_print
        println("  ...and $(length(unique_mis) - max_print) more")
    end
end

# compare against an external reference file if present
ref_path = "/home/alampres/WSTrack.jl-main/phase_space_by_element_exactbeta_exactH_Jutrack.txt"
if isfile(ref_path)
    compare_phase_space_files(output_path, ref_path;
        atol=Dict(:x=>1e-4, :px=>1e-5, :y=>1e-4, :py=>1e-5, :z=>1e-4, :d=>1e-5),
        diff_out_path="phase_space_diffs.txt")
else
    @info "Reference file not found" ref_path
end



    
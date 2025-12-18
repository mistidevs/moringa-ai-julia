if length(ARGS) < 1
    println("Usage: julia cli_args.jl <seed> [max_iters]")
    exit(1)
else
    seed_val = parse(Int, ARGS[1])
    max_iters_val = length(ARGS) >= 2 ? parse(Int, ARGS[2]) : 1000
    mid_square_iter(seed_val, max_iters_val)
end

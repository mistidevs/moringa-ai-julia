function mid_square_iter(seed::Integer, max_iters::Int=1000; verbose::Bool=true, print_every::Int=1)
    """
    Mid-square algorithm with optional controlled printing.
    
    Arguments:
    - seed: starting integer (any positive integer)
    - max_iters: maximum iterations
    - verbose: whether to print iteration info
    - print_every: print info every N iterations (default 1 = every iteration)
    """

    number = BigInt(seed)
    if number < 0
        error("Seed must be non-negative.")
    end

    mid_size = floor(Int, log10(number)) + 1
    modulus = BigInt(10)^mid_size
    divisor = BigInt(10)^(mid_size ÷ 2)
    seen = Set{BigInt}()

    if verbose && print_every > 0
        println("Start seed: $number (mid_size = $mid_size)")
    end

    for i in 1:max_iters
        sq = number * number
        number = (sq ÷ divisor) % modulus

        # Print every N iterations if verbose
        if verbose && (i % print_every == 0)
            println("#$i: square = $sq -> middle = $number")
        end

        if number == 0
            println("Stopped: middle digits became zero at iteration $i.")
            break
        end

        if number in seen
            println("Stopped: cycle detected with number $number at iteration $i.")
            break
        end

        push!(seen, number)
    end
end


# --------------------------
# Main program
# --------------------------
function main()
    if length(ARGS) < 1
        println("Usage: julia mid_square_optimized.jl <seed> [max_iters]")
        exit(1)
    end

    seed_val = parse(BigInt, ARGS[1])
    max_iters_val = length(ARGS) >= 2 ? parse(Int, ARGS[2]) : 1000

    elapsed = @elapsed mid_square_iter(seed_val, max_iters_val; verbose=true, print_every=100000)
    println("Elapsed time: $(elapsed) seconds")
end

# Only run main if executed directly
if abspath(PROGRAM_FILE) == @__FILE__
    main()
end

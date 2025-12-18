function mid_square_iter(seed::BigInt, max_iters::BigInt=1000000)
    """
    Run mid-square iterations starting from seed (any non-negative integer),
    printing each step and timing the entire process.
    mid_size is automatically set to the number of digits in seed.
    """
    if seed < 0
        error("Seed must be a non-negative integer.")
    end

    mid_size = length(string(seed))

    seen = Set{BigInt}() # To avoid Int64 Buffer overflows use the BigInt type
    number = seed

    modulus = 10^mid_size
    divisor = 10^(mid_size ÷ 2)

    println("Start seed: $number (mid_size = $mid_size)")

    for i in 1:max_iters
        sq = number * number

        number = (sq ÷ divisor) % modulus # Extract middle digits using integer arithmetic; faster than string manipulation

        # Optional verbose printing
        println("#$i: square = $sq -> middle = $number")

        if number == 0
            println("Stopped: middle digits became zero at iteration $i.")
            break
        end

        if number in seen
            println("Stopped: cycle detected with number $number at iteration $i.")
            break
        end

        push!(seen, number) # Record the number to detect cycles
    end

end

function main()
    if length(ARGS) < 1
        println("Usage: julia main_execution.jl <seed> [max_iters]")
        exit(1)
    else
        seed_val = parse(BigInt, ARGS[1]) # Pick the seed value from command line
        max_iters_val = length(ARGS) >= 2 ? parse(BigInt, ARGS[2]) : BigInt(1000000) # Pick max_iters if provided; default to 1,000,000
        elapsed = @elapsed begin # Begin tracking elapsed time
            mid_square_iter(seed_val, max_iters_val)
        end
        println("Elapsed time: $(elapsed) seconds")
    end
end


# Only run main if this file is executed directly
if abspath(PROGRAM_FILE) == @__FILE__
    main()
end

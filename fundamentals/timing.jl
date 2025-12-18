start_time = time()

# code block whose execution time is to be measured

elapsed_time = time() - start_time
println("Elapsed time: $(elapsed_time) seconds")

elapsed = @elapsed begin
    # code block whose execution time is to be measured
end
println("Elapsed time: $(elapsed) seconds")

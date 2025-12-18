seen = Set{Int}()
if number in seen
    println("Duplicate found: $number")
else
    push!(seen, number) # Adds an element to the set
end

if number == 0
    println("Stopped: zero")
    break
end

if number in seen
    println("Stooped cycle detected with number: $number")
    break
end

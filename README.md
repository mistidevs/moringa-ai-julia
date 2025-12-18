# A Julia Toolkit for the PRNG Mid Square Algorithm Toolkit

## Abstract

I chose Julia since I am currently deepening my expertise in data science through targeted learning and practical projects (including academic qualifications) alongside my software engineering competencies.

My end goal is to write code (in Julia) that implements a period determiner for the mid square algorithm in pseudorandom number generation (PRNG). This algorithm is one I already implemented in Python (as part of my data science coursework). Check the file `mid_square_algorithm.py` for the code in Python. To validate whether Julia holds up to its claim of having C-like speed (hence it can be inferred to be faster than Python) the code execution will be timed using their respective built-in timing modules.

## Introduction

Julia is a high-performance, open-source programming language known for its speed and ease in scientific computing, data science, and machine learning. It is informally lauded for offering Python-like syntax with C-like speed. Julia has been used by the Climate Modelling Alliance, NASA and the Federal Aviation Administration (FAA).

Within the Climate Modelling Alliance it modelled global climate change. Within NASA it analyzed astronomical datasets and simulated celestial projects. Moreover, within the the FAA it developed next-generation airborne collision avoidance programs. Finally, the Celeste project processed astronomical data on a supercomputer using Julia and achieved petaflop performance.

## System Requirements

Julia is a cross-platform programming language thus supports Linux, MacOS and Windows natively. Julia requires text editor and a `.jl` file. Thus nano, emacs or vi suffice. Nonetheless, since I appreciate intellisense and other modern programming features I opted to use VS Code. Moreover, I opted to use `juliaup` since it automatically manages and updates Julia versions. This means that multiple Julia versions can be installed side by side on a single machine. This is a feature I wanted. For my OS I used WSL Ubuntu 24.04.03.

## Installation and Setup

To install use the shell script provided by Julia.

```shell
curl -fsSL https://install.julialang.org | sh
```

![Installing Julia using the Shell Script](screenshots/Installing_Julia.png)

After installation, log out and log back in (GUI) or restart the terminal (GUI/CLI).

The Julia CLI is:

![Julia CLI](screenshots/Initializing_Julia.png)

## Minimal Working Example

The example runs the mid square algorithm from pseudorandom number generation (PRNG) in Julia. The prompt journal details my interaction with AI. I started by:

- Learning the needed fundamentals to translate the Python code (check the `fundamentals/` directory)
- Implementing the function myself
- Making mistakes by writing Pythonic adjacent code
- Understanding my mistakes by studying up on Julia's philosophy
- Updating my code to be idiomatic
- Experiencing a buffer overflow from using the `Int64` data type
- Optimising my code even further

The Julia code that is the brain of the whole operation is:

```julia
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
```

Julia excels at crunching large numbers. By using the number `2,1358,909,505,050` and attempting to determine its period Julia (using the optimised code that prints every 100,000 iterations) crunched it in `~ 2 seconds`:

```bash
misti@Misti-Envy:~/learning/Moringa-School/moringa-ai-julia$ julia ./mid_square_algorithm_optimised.jl 21358909505050 10000000
Start seed: 21358909505050 (mid_size = 14)
#100000: square = 1357308333673299585132558481 -> middle = 33367329958513
#200000: square = 3442117690115816501388638209 -> middle = 69011581650138
#300000: square = 4140473863315808976564453025 -> middle = 86331580897656
#400000: square = 5612763088735367798198459536 -> middle = 8873536779819
#500000: square = 5957894710247156031840860736 -> middle = 71024715603184
#600000: square = 154702874154390494598256644 -> middle = 87415439049459
#700000: square = 722639855682442790598071556 -> middle = 85568244279059
#800000: square = 434186960854872183245333764 -> middle = 96085487218324
#900000: square = 4248388844836953535077470224 -> middle = 84483695353507
#1000000: square = 9650552512879282951934636401 -> middle = 51287928295193
#1100000: square = 2603111030847131264837724736 -> middle = 3084713126483
#1200000: square = 346944873775610018648593296 -> middle = 87377561001864
#1300000: square = 5935402573522187305569084225 -> middle = 57352218730556
#1400000: square = 1884870286883153170230529201 -> middle = 28688315317023
#1500000: square = 8985349560181866216973747876 -> middle = 56018186621697
#1600000: square = 5184408564226591286889922929 -> middle = 56422659128688
#1700000: square = 7321513181112088321363781764 -> middle = 18111208832136
#1800000: square = 5055025300065768228092523076 -> middle = 30006576822809
#1900000: square = 4826087136739206591556464121 -> middle = 13673920659155
#2000000: square = 4471755354761463409626389056 -> middle = 35476146340962
#2100000: square = 4712293632053271902522054416 -> middle = 63205327190252
#2200000: square = 7392723027192074829541815556 -> middle = 2719207482954
#2300000: square = 9674365721003333152077219025 -> middle = 72100333315207
#2400000: square = 5867121378958133499170989321 -> middle = 37895813349917
Stopped: cycle detected with number 95456010000000 at iteration 2491504.
Elapsed time: 1.955661824 seconds
```

Python took `~260` seconds. This shows Julia had a `130x` speed up over Python.

```bash
misti@Misti-Envy:~/learning/Moringa-School/moringa-ai-julia$ python3 ./mid_square_algorithm.py 21358909505050
Start seed: 21358909505050 (mid_size = 14)
...
Stopped: number 95456010000000 already seen — entering a cycle at iteration 2491504.
Total time: 260.807952 seconds
```

The period of `2,1358,909,505,050` is `2,491,504`.

## Common Issues & Fixes

I faced an issue when using the `Int64` data type in Julia. I faced a buffer overflow since the squares of very large numbers exceed the `Int64` limits. This led me to inquire how to resolve this from the GPT. To resolve this I needed to shift to the `BigInt` data type that handles such arbitrarily large numbers effortlessly.

My `JOURNAL.md` file details my iterative process with the GPT.

## References

Bezanson, J., Edelman, A., Karpinski, S., & Shah, V. B. (2017). Julia: A fresh approach to numerical computing. SIAM Review, 59(1), 65–98. https://doi.org/10.1137/141000671

Climate Modeling Alliance. (2023). Global climate simulations using Julia. Retrieved December 18, 2025, from https://climatealliance.org/julia-simulations

Federal Aviation Administration. (2020). Next-generation airborne collision avoidance system development. FAA Technical Reports. https://www.faa.gov/research

NASA. (2021). Astronomical data analysis using Julia. NASA Technical Reports Server. https://ntrs.nasa.gov

Bezanson, J., Karpinski, S., Shah, V., & Edelman, A. (2012). Julia programming language [Computer software manual]. MIT. https://julialang.org/

Villegas, S. (2020). High-performance computing with Julia: Celeste project case study. JuliaCon Proceedings. https://juliacon.org

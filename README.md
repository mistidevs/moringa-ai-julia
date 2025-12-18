# Building a Beginner's Toolkit for Julia

## Abstract

I chose Julia. I chose Julia since I am currently deepening my expertise in data science through targeted learning and practical projects alongside my software engineering comptencies.

My end goal is to write code (in Julia) that implements a period determiner for the mid square algorithm in pseudorandom number generation (PRNG). This algorithm is one I already implemented in Python (as part of my data science coursework). Check the file `mid_square_algorithm.py` for the code in Python. To validate whether Julia holds up to its claim of having C-like speed (hence it can be inferred to be faster than Python) the code execution will be timed using their respective built-in timing modules.

## Introduction

Julia is a high-performance, open-source programming language known for its speed and ease in scientific computing, data science, and machine learning. It is informally lauded for offering Python-like syntax with C-like speed. Julia has been used by the Climate Modelling Alliance, NASA and the Federal Aviation Administration (FAA). Within the Climate Modelling Alliance it modelled global climate change. Within NASA it analyzed astronomical datasets and simulated celestial projects. Moreover, within the the FAA it developed next-generation airborne collision avoidance programs. Finally, the Celeste project processed astronomical data on a supercomputer using Julia and achieved petaflop performance.

## System Requirements

Julia is a cross-platform programming language thus supports Linux, MacOS and Windows natively. Julia requires text editor and a `.jl` file. Thus nano, emacs or vi suffice. Nonetheless, since I appreciate intellisense and other modern programming features I opted to use VS Code. Moreover, I opted to use `juliaup` since it automatically manages and updates Julia versions. This means that multiple Julia versions can be installed side by side on a single machine. This is a feature I wanted.

## Installation and Setup

To install use the shell script provided by Julia.

```shell
curl -fsSL https://install.julialang.org | sh
```

![Installing Julia using the Shell Script](screenshots/Installing_Julia.png)

After installation, log out and log back in (GUI) or restart the terminal (CLI).

The Julia CLI is:

![Julia CLI](screenshots/Initializing_Julia.png)

## Minimal Working Example

- Describe what the example does.
- Paste code with inline comments.
- Provide expected output.

## Prompt Journal

- Prompt used: Link to the curriculum for the prompt.
- AI’s response summary: Brief part of the response that addresses the problem.
- Evaluation of its helpfulness.

## Common Issues & Fixes

- What didn’t work initially?
- Errors and how you resolved them.
- Links to StackOverflow, forums, etc.

## References

- Official docs
- Video links
- Helpful blog posts

module Day02

using ...AdventOfCode
using ..AoC2026

const YEAR = parse(Int, splitdir(@__DIR__)[end])
const DAY = parse(Int, match(r"day(\d+).jl", basename(@__FILE__))[1])
const WHEEL = "roygbv"
const N = length(WHEEL)

pos(c) = findfirst(c, WHEEL)
# Always move forward. Landing on the current color costs a full turn.
forward(src, dst) = mod(dst - src - 1, N) + 1

function cost(colors)
    cur = 1
    total = 0
    for c in colors
        nxt = pos(c)
        total += forward(cur, nxt)
        cur = nxt
    end
    return total
end

part_one(input) = cost(rstrip(input))

function part_two(input)
    s = rstrip(input)
    seen = falses(N)
    for c in s
        seen[pos(c)] = true
    end
    # Clockwise steps from r to the next present color. Only r is a full turn.
    gap = something(findfirst(i -> seen[i], 2:N), N)
    return N * (length(s) - 1) + gap
end

@testitem "Day02" begin
    using AdventOfCode: get_input
    using AdventOfCode.AoC2026.Day02: part_one, part_two, YEAR, DAY
    input = get_input(YEAR, DAY)

    sample = "roygbvroygbvroygbv"

    @testset "Part One" begin
        @test part_one(sample) == 23
        @test part_one(input) == 3701
    end

    @testset "Part Two" begin
        @test part_two(sample) == 103
        @test part_two(input) == 6091
    end
end

end

module Day01

using ...AdventOfCode
using ..AoC2026

const YEAR = parse(Int, splitdir(@__DIR__)[end])
const DAY = parse(Int, match(r"day(\d+).jl", basename(@__FILE__))[1])

counts(input) = counter(parse.(Int, split(input)))

function part_one(input)
    return prod(n for (n, _) in nlargest(counts(input), 3))
end

function part_two(input)
    return prod(n for (n, _) in nsmallest(counts(input), 3))
end

@testitem "Day01" begin
    using AdventOfCode: get_input
    using AdventOfCode.AoC2026.Day01: part_one, part_two, YEAR, DAY
    input = get_input(YEAR, DAY)

    sample = """57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76"""

    @testset "Part One" begin
        @test part_one(sample) == 186276
        @test part_one(input) == 57062816
    end

    @testset "Part Two" begin
        @test part_two(sample) == 193050
        @test part_two(input) == 163021374
    end
end

end

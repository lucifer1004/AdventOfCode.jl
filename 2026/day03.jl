module Day03

using ...AdventOfCode
using ..AoC2026

const YEAR = parse(Int, splitdir(@__DIR__)[end])
const DAY = parse(Int, match(r"day(\d+).jl", basename(@__FILE__))[1])

function points(input)
    return [Complex(i, j)
            for (i, line) in enumerate(split(rstrip(input), '\n'))
            for (j, c) in enumerate(line) if c == '#']
end

# `a` and `b` are one diagonal. The other diagonal is that vector rotated by 90°.
# Coordinates are doubled so the corners stay on integers.
function count_squares(pts; aligned = false)
    doubled = Set(2p for p in pts)
    cnt = 0
    for i in eachindex(pts), j in (i + 1):lastindex(pts)

        a, b = pts[i], pts[j]
        d = b - a
        aligned && abs(real(d)) != abs(imag(d)) && continue
        c1 = a + b - im * d
        c2 = a + b + im * d
        c1 in doubled && c2 in doubled && (cnt += 1)
    end
    # Each square has two diagonals.
    return cnt ÷ 2
end

part_one(input) = count_squares(points(input); aligned = true)
part_two(input) = count_squares(points(input))

@testitem "Day03" begin
    using AdventOfCode: get_input
    using AdventOfCode.AoC2026.Day03: part_one, part_two, YEAR, DAY
    input = get_input(YEAR, DAY)

    sample = """#...#..
.......
..#...#
.......
#...#..
.......
..#...#"""

    sample2 = """#..#..#
.......
.......
#..#..#
.......
.......
#..#..#"""

    @testset "Part One" begin
        @test part_one(sample) == 2
        @test part_one(input) == 384
    end

    @testset "Part Two" begin
        @test part_two(sample2) == 6
        @test part_two(input) == 1785
    end
end

end

module Day04

using ...AdventOfCode
using ..AoC2026

const YEAR = parse(Int, splitdir(@__DIR__)[end])
const DAY = parse(Int, match(r"day(\d+).jl", basename(@__FILE__))[1])

# A length L fits when each residue class mod L holds at most one concrete color.
function fits(s, L)
    pat = fill('?', L)
    for (i, c) in enumerate(s)
        c == '?' && continue
        r = mod1(i, L)
        if pat[r] == '?'
            pat[r] = c
        elseif pat[r] != c
            return false
        end
    end
    return true
end

min_period(s) = findfirst(L -> fits(s, L), 1:length(s))::Int

part_one(input) = sum(min_period, eachsplit(rstrip(input), '\n'))
part_two(input) = min_period(replace(rstrip(input), '\n' => ""))

@testitem "Day04" begin
    using AdventOfCode: get_input
    using AdventOfCode.AoC2026.Day04: part_one, part_two, YEAR, DAY
    input = get_input(YEAR, DAY)

    sample = """rgbrgbrgbr
?rv
o??v???y
??bg?v??
??b?????
???"""

    @testset "Part One" begin
        @test part_one(sample) == 16
        @test part_one(input) == 8039
    end

    @testset "Part Two" begin
        @test part_two(sample) == 29
        @test part_two(input) == 1765
    end
end

end

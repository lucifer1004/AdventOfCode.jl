module AoC2026

for day in 1:3
    filename = joinpath(@__DIR__, "..", "2026", "day$(lpad(day, 2, '0')).jl")
    include(filename)
end

end

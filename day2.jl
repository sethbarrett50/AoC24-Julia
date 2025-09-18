using Pkg
Pkg.activate(".")

function is_safe(diffs::AbstractVector{<:Integer})::Bool
    isempty(diffs) && return false 
    req1 = all(>(0), diffs) || all(<(0), diffs)
    req1 || return false
    return all(1 .<= abs.(diffs) .<= 3)
end

parse_levels(line::AbstractString)::Vector{Int} = parse.(Int, split(line))

function is_safe_with_dampener(levels::AbstractVector{<:Integer})::Bool
    n = length(levels)

    for i in 1:n
        cand = Vector{eltype(levels)}(undef, n - 1)
        if i > 1
            cand[1:i-1] = @view levels[1:i-1]
        end
        if i < n
            cand[i:n-1] = @view levels[i+1:n]
        end
        is_safe(diff(cand)) && return true
    end
    return false
end

function main(path::AbstractString)::Tuple{Int,Int}
    part1::Int = 0
    part2::Int = 0
    for line in eachline(path)
        levels = parse_levels(line)
        if is_safe(diff(levels))
            part1 += 1
            part2 += 1     
        elseif is_safe_with_dampener(levels)
            part2 += 1
        end
    end
    return (part1, part2)
end

safe1, safe2 = main("input/day2.txt")
println("Day2.0: $safe1\nDay2.5: $safe2")
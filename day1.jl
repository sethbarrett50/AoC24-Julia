using Pkg
Pkg.activate(".")

lines = readlines("./input/day1.txt")
leftNums, rightNums = Vector{Int}(), Vector{Int}()

for line in lines
    numbers = split(line)
    push!(leftNums, parse(Int64, numbers[1]))
    push!(rightNums, parse(Int64, numbers[2]))
end

sort!(leftNums)
sort!(rightNums)


function distCalc(leftNums::Vector{Int}, rightNums::Vector{Int})::Int64
    dist = 0
    for (leftNum, rightNum) in zip(leftNums, rightNums)
        dist += abs(leftNum - rightNum)
    end
    return dist
end
totalDist = distCalc(leftNums, rightNums)

println("Day 1.0: $totalDist")

function countSim(leftNums::Vector{Int}, rightNums::Vector{Int})::Int64
    simScore = 0
    for leftNum in leftNums
        simScore += leftNum * count(rightNums .== leftNum)
    end
    return simScore
end
simScore = countSim(leftNums, rightNums)


println("Day 1.5: $simScore")
using Pkg
Pkg.activate(".")

lines = readlines("input/day2.txt")


function isSafe(distances::AbstractVector{<:Integer})::Bool
    safe1 = all(i > 0 for i in distances) || all(i < 0 for i in distances)
    safe2 = all(abs(i) >= 1 && abs(i) <= 3 for i in distances)
    return safe1 && safe2
end
    
function main()::Tuple{Int,Int}
    safeReports1 = 0  
    safeReports2 = 0
    for line in lines
        nums = [parse(Int64, strNum) for strNum in split(line)]
        distances = [nums[i] - nums[i + 1] for i in 1:length(nums) - 1]

        if isSafe(distances)
            safeReports1 += 1
            safeReports2 += 1
        else
            for i in 1:length(distances)
                tempDists = distances[1:i-1]
                if i < length(distances)
                    tempDists = vcat(tempDists, distances[i+1:end])
                end

                if isSafe(tempDists)
                    safeReports2 += 1
                end
            end
        end
    end
    return safeReports1, safeReports2
end

safe1, safe2 = main()
println("Day2.0: $safe1\nDay2.5: $safe2")
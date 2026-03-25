-- for loop and Tables:
-- Theory:
-- for loop counts from one number to another. Example:
-- for i = 1, 5, 2 do -- start at 1, end at 5, step 2
--     print("Counting: " .. i)
-- end

for i = 1, 100, 10 do
    print("We passed: " .. i .. " steps")
end

-- Table - data structure to store multiple values
local friends = {"Joker", "Alex", "Brother"}

for fri = 1, 3 do
    print("Friend #" .. fri .. " is named " .. friends[fri])
end

local friends1 = {"Alex", "Oleg", "Sergey", "Joker"}

for i = 1, #friends1 do
    print("I have friend #" .. i .. ". His name is " .. friends1[i])
end

local tasks = {"Win Tournament", "Check Horoscope", "Do 10 push-ups", "Do warm-up"}

for i = 1, #tasks do
    print("Today is day " .. i .. ". My goal: " .. tasks[i])
end

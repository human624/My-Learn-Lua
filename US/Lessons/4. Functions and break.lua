-- Repeating for loop and Functions:

local score = 0

for i = 1, 5 do
    if i == 3 then
        print("I'm tired. How many rounds did I run and how much did I earn?")
        break -- stops the loop
    end

    score = score + 10
    print("I ran round " .. i .. ". I earned " .. score)
end

-- Functions (with parameters and return):
-- A function is a block of code you can reuse multiple times

local function doubleScore(score1)
    print("Your doubled score: " .. score1 * 2)
end

doubleScore(10)
doubleScore(50)
doubleScore(100)

-- Function with return example:
local function FullPower(bp)
    return bp + 100
end

local hero_power = FullPower(50)
print("Hero power: " .. hero_power)

local mobs = {20, 50, 100}

for i = 1, #mobs do
    print("Mob #" .. i .. " now has power " .. FullPower(mobs[i]))
end

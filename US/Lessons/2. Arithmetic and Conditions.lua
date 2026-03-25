-- Arithmetic and First Conditions:
-- Addition and Subtraction
local salary = 500
local taxes = 240
local bonus = 150

salary = salary - taxes
print("Salary after taxes: " .. salary)

salary = salary + bonus
print("Salary after taxes and bonus: " .. salary)

-- Multiplication and Division
local num1 = 135
local num2 = 23

print("Captcha: multiply two numbers, then divide the same numbers")

local captcha_ans1 = num1 * num2
print("Captcha answer 1: " .. captcha_ans1)

local captcha_ans2 = num1 / num2
print("Captcha answer 2: " .. captcha_ans2)

-- Comparisons and first conditions
local age = 18
local limit = 18

if age >= limit then
    print("You can enter the website")
else
    print("You cannot enter the website")
end

-- Comparisons:
-- print(10 > 5)   -- true
-- print(10 == 5)  -- false
-- print(10 ~= 5)  -- true

-- Logical operators: and, or, not
local score = 70

if score >= 75 then
    print("Grade: 5")
elseif score >= 50 and score < 75 then
    print("Grade: 4. Good, but can improve.")
elseif score >= 25 and score < 50 then
    print("Grade: 3. Try to get a higher score.")
else
    print("Grade: 2. You failed the test!")
end

local age1 = 23
local passport = true

if age1 >= 18 or passport then
    print("You confirmed you can play CS:GO")
else
    print("You did not confirm you can play CS:GO")
end

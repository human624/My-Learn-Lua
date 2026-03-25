-- New kind of variables (global) and a bit about local variables:
-- Theory:
-- There are 2 types of variables: global and local. Here are the differences:
-- 1. Local variables - exist only within one block of code and cannot be accessed outside. Example:

-- local function test()
--     local test_var = test + 5
--     print(test_var) -- No error here, as the variable is inside the function block
-- end
--
-- print(test_var) -- Error here, because test_var is only inside the function block

local function Power(mp)
    return mp + 100
end

local mobs = {25, 50, 100, 150}

for i = 1, #mobs do
    local mob_power = Power(mobs[i])
    if mob_power >= 200 then
        print("Mob #" .. i .. " becomes a boss, power: " .. mob_power)
    else
        print("Mob #" .. i .. " is too weak, power: " .. mob_power)
    end
end

-- New tables called Dictionaries:
-- Dictionary - a table with more information, for example hero's level, name, and health
-- You can modify dictionary values, just like with functions:
-- local player = {
--     name = "human624",
--     health = 100,
--     lvl = 5
-- }
--
-- print(player.name) -- Outputs: human624
-- print(player.health) -- Outputs: 100
--
-- player.health = player.health - 20 -- Updates player health via dictionary

-- Example with dictionaries:

local hero = {
    name = "Atomic",
    power = 40,
    is_boss = false,
    health = 100,
    strength = 50
}

local mob = {
    name = "Ogr",
    power = 40,
    health = 48,
    strength = 20,
}

print("Hero " .. hero.name .. " fought " .. mob.name)
print("During the battle, hero " .. hero.name .. " took " .. mob.strength .. " damage")
hero.health = hero.health - mob.strength
print("Hero " .. hero.name .. " has " .. hero.health .. " HP left")
print("Hero " .. hero.name .. " also hit " .. mob.name)
mob.health = mob.health - hero.strength
print(mob.name .. " took " .. hero.strength .. " damage and died")
hero.power = mob.power + hero.power
if hero.power >= 70 then
    print("Hero " .. hero.name .. " now has " .. hero.power .. " energy. He is now a boss")
else
    print("Hero " .. hero.name .. " now has " .. hero.power .. " energy. He is not a boss yet")
end

-- You can also add a function (self) to a dictionary
-- self - a function that refers to itself (the player). Example:

local warrior = {
    hp = 100,
    power = 20,
    name = "Arc",
    takeDamage = function(self, damage)
        self.hp = self.hp - damage
        print(self.name .. " took " .. damage .. " damage. Remaining HP: " .. self.hp)
    end,
    attack = function(self, target)
        print(self.name .. " attacks target " .. target.name)
        target:takeDamage(self.power)
    end
}

local archer = {
    hp = 80,
    power = 25,
    name = "Archero",
    takeDamage = function(self, damage)
        self.hp = self.hp - damage
        print(self.name .. " took " .. damage .. " damage. Remaining HP: " .. self.hp)
    end,
    attack = function(self, target)
        print(self.name .. " attacks target " .. target.name)
        target:takeDamage(self.power)
    end
}

warrior:attack(archer)

-- Logic explanation:
-- 1. Two dictionaries (tables) are created, each with takeDamage and attack functions.
-- 2. takeDamage has parameter 'damage' and reference 'self'.
-- 3. attack has parameter 'target' and reference 'self'.
-- 4. target:takeDamage(self.power) calls the damage function, using the attacker's power.
-- 5. When warrior:attack(archer) is called, 'archer' becomes 'target'.
-- 6. Inside takeDamage, 'self' now refers to the target (archer), so the damage is applied correctly.

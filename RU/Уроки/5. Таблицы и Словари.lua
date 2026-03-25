-- Новый вид Переменных (global) и немного про Переменные (local):
-- Немного Теории:
-- Есть 2 типа Переменных, это global и local, вот их отличия:
-- 1. local переменные - это те переменные, которые находятся в 1 блоке кода, и не могут за него выйти. Например:

-- local function test()
--     local test_per = test + 5
--     print(test_per) -- Тут ошибке НЕ будет, так как мы использовали переменную, которая в блоке функции
-- end
--
-- print(test_per) -- Тут будет ошибка, так как переменная test_per находится только в блоке функции

local function Power(mp)
    return mp + 100
end

local mobs = {25, 50, 100, 150}

for i = 1, #mobs do
    local mob_power = Power(mobs[i])
    if mob_power >= 200 then
        print("Моб №" .. i .. " становится боссом, его сила " .. mob_power)
    else
        print("Моб №" .. i .. " слишком слаб, его сила " .. mob_power)
    end
end

-- Новые Таблицы, называются Словарями:
-- Словарь - таблица, но с большей информацией, например с уровнем героя, его именем и его здоровьем
-- И информацию со словарей можно будет изменить, как и с Функцией:
-- local player = {
--     name = "human624",
--     health = 100,
--     lvl = 5
-- }
--
-- print(player.name) -- Выведет: human624
-- print(player.health) -- Выведет: 100
--
-- player.health = player.health - 20 -- Тут мы уже через обращение к словарю изменили его данные

-- Тест с использованием Словарей:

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
print("Герой " .. hero.name .. " сразился с " .. mob.name)
print("В ходе битвы, герой " .. hero.name .. " получил " .. mob.strength .. " урона")
hero.health = hero.health - mob.strength
print("У героя " .. hero.name .. ", осталось " .. hero.health .. " хп")
print("Герой " .. hero.name .. ", также ударил " .. mob.name)
mob.health = mob.health - hero.strength
print(mob.name .. " получил " .. hero.strength .. " урона и умер")
hero.power = mob.power + hero.power
if hero.power >= 70 then
    print("У героя " .. hero.name .. " стало " .. hero.power .. " энергии. Он теперь босс")
else
    print("У героя " .. hero.name .. " стало " .. hero.power .. " энергии. Он пока не босс")
end

-- Также в Словарь можно добавить Функцию (self)
-- Функция (self) - это функция, которая обращается сама к себе, в примере ниже, это функция обращается сама к себе, то есть
-- к игроку. Функция (self) очень полезна, чтобы не писать:
-- 
-- hero.health = hero.health - mob.strength -- Вместо этого можно написать:
-- 
-- local player = {
--     name = "Ace",
--     hp = 100,
--     takeDamage = function (self, damage) -- Тут мы создаем функцию takeDamage, где в будущем мы сможет ее использовать
-- Тут 'self', является ссылкой на таблицу player
--         self.hp = self.hp - damage -- self.hp это тоже самое как player.hp, но только мы сможем ее использовать в будущем
--         print(self.name .. " ранен")
--     end
-- }
--
-- player:takeDamage(30) -- Главное через двоеточие, потому, что оно делает:
-- 1. (то, что слева: player) - автоматически прыгает в self
-- 2. (то, что в takeDamage) - автоматически прыгает в 'damage', так как self - это ссылка
-- И тут получилось, что мы дали значение damage и через ссылку 'player' получил урон

local warrior = {
    hp = 100,
    power = 20,
    name = "Arc",
    takeDamage = function (self, damage)
        self.hp = self.hp - damage
        print("Игроку " .. self.name .. " нанесли урон " .. damage .. ". У него осталось " .. self.hp .. " хп")
    end,
    attack = function (self, target)
        print(self.name .. " атакует цель " .. target.name)
        target:takeDamage(self.power)
    end
}

local archer = {
    hp = 80,
    power = 25,
    name = "Archero",
    takeDamage = function (self, damage)
        self.hp = self.hp - damage
        print("Игроку " .. self.name .. " нанесли урон " .. damage .. ". У него осталось " .. self.hp .. " хп")
    end,
    attack = function (self, target)
        print(self.name .. " атакует цель " .. target.name)
        target:takeDamage(self.power)
    end
}

warrior:attack(archer)

-- Разбор логики:
--
-- 1. Сначала мы создали два словаря (таблицы), внутри которых прописали данные и функции:
--    takeDamage (получение урона) и attack (совершение атаки).
--
-- 2. В функции takeDamage мы создали параметр 'damage' и первую ссылку 'self'.
--    В функции attack мы создали параметр 'target' (цель) и вторую ссылку 'self'.
--
-- 3. Через строку 'target:takeDamage(self.power)' внутри атаки мы обратились к функции
--    получения урона. При этом 'self.power' — это энергия (сила) именно атакующего игрока.
--
-- 4. Когда мы ниже вызвали 'warrior:attack(archer)', произошла подстановка:
--    Игрок 'archer' встал на место 'target'. Получилось, что 'warrior' атакует цель 'archer'.
--
-- 5. В этот момент 'archer' (как цель) сам обратился к своей функции 'takeDamage'.
--    Внутри 'takeDamage' на место ссылки 'self' встал уже сам 'archer'.
--
-- 6. Итог: игроку 'archer' нанесли урон, который был равен энергии 'warrior'. 
--    Пока мы были в функции атаки, 'self' указывал на Воина, но как только 
--    вызов перешел в 'takeDamage', всё управление пошло через 'self' Арчера.

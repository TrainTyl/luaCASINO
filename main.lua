local slot1 = 1
local slot2 = 2
local slot3 = 3

local function spin(slot)
    slot = math.random(9)
    return slot
end

slot1 = spin(slot1)
slot2 = spin(slot2)
slot3 = spin(slot3)

print(slot1 .. slot2 .. slot3)
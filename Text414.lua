getgenv().AUTO_EQUIP2 = not getgenv().AUTO_EQUIP2

if not getgenv().AUTO_EQUIP2 then
    return
end

repeat task.wait() until game:IsLoaded()

local Players = game:GetService("Players")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local backpack = player:WaitForChild("Backpack")

local minHealth = 100
local maxHealth = 100

--------------------------------------------------
-- FUNCIONES
--------------------------------------------------

local function getHealth()
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        return humanoid.Health
    end
end

local function isToolValid(tool)
    if not tool:IsA("Tool") then return false end

    local stats = tool:FindFirstChild("ToolStats")
    if not stats then return false end

    local heal = stats:FindFirstChild("HealthRestore")
    if not heal then return false end

    local health = getHealth()

    if health and health <= minHealth and (health + heal.Value <= maxHealth) then
        return true
    end
end

local function hasValidEquipped()
    for _, tool in ipairs(character:GetChildren()) do
        if isToolValid(tool) then
            return true
        end
    end
    return false
end

--------------------------------------------------
-- LOOP
--------------------------------------------------

task.spawn(function()
    while getgenv().AUTO_EQUIP2 do

        local health = getHealth()

        if health and health < maxHealth then

            if not hasValidEquipped() then

                for _, tool in ipairs(backpack:GetChildren()) do
                    if isToolValid(tool) then
                        tool.Parent = character
                        break
                    end
                end

            end

        end

        task.wait(0.3)
    end
end)

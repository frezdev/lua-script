-- Speed & Jump
-- Script simple

local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")
local p = Players.LocalPlayer

-- MENSAJE EN PANTALLA
pcall(function()
    StarterGui:SetCore("SendNotification", {
        Title = "Script activado ✅",
        Text = "Creador: Carlos Florez (frezdev) 😎",
        Duration = 5
    })
end)

local SPEED = 60   -- cambia si quieres
local JUMP  = 100  -- cambia si quieres

task.spawn(function()
    while task.wait(0.5) do
        local char = p.Character
        if char then
            local h = char:FindFirstChildOfClass("Humanoid")
            if h then
                h.WalkSpeed = SPEED
                h.JumpPower = JUMP
            end
        end
    end
end)

--[[
    Keiner Boost Menu
    Juego: Steal a Brainrot
    Creador: Keiner Fontalvo
    Local / Seguro
]]

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local humanoid
local function loadChar(char)
    humanoid = char:WaitForChild("Humanoid")
end
if player.Character then loadChar(player.Character) end
player.CharacterAdded:Connect(loadChar)

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "KeinerMenu"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

-- BOTÓN PEQUEÑO "KEINER"
local mini = Instance.new("TextButton", gui)
mini.Size = UDim2.new(0,120,0,40)
mini.Position = UDim2.new(0,15,0.5,0)
mini.Text = "Keiner"
mini.BackgroundColor3 = Color3.fromRGB(120,0,255)
mini.TextColor3 = Color3.new(1,1,1)
mini.Font = Enum.Font.GothamBold
mini.TextSize = 16
Instance.new("UICorner", mini).CornerRadius = UDim.new(0,20)

-- PANEL PRINCIPAL
local panel = Instance.new("Frame", gui)
panel.Size = UDim2.new(0,260,0,260)
panel.Position = UDim2.new(0.35,0,0.3,0)
panel.BackgroundColor3 = Color3.fromRGB(20,20,30)
panel.Visible = false
panel.Active = true
panel.Draggable = true
Instance.new("UICorner", panel).CornerRadius = UDim.new(0,18)

-- TÍTULO
local title = Instance.new("TextLabel", panel)
title.Size = UDim2.new(1,0,0,40)
title.BackgroundTransparency = 1
title.Text = "KEINER BOOST"
title.Font = Enum.Font.GothamBold
title.TextSize = 18
title.TextColor3 = Color3.fromRGB(180,120,255)

-- SPEED
local speedBox = Instance.new("TextBox", panel)
speedBox.Position = UDim2.new(0.1,0,0.25,0)
speedBox.Size = UDim2.new(0.8,0,0,36)
speedBox.Text = "Speed (16)"
speedBox.Font = Enum.Font.Gotham
speedBox.TextSize = 14
speedBox.TextColor3 = Color3.new(1,1,1)
speedBox.BackgroundColor3 = Color3.fromRGB(35,35,45)
Instance.new("UICorner", speedBox)

-- JUMP
local jumpBox = Instance.new("TextBox", panel)
jumpBox.Position = UDim2.new(0.1,0,0.4,0)
jumpBox.Size = UDim2.new(0.8,0,0,36)
jumpBox.Text = "Jump (50)"
jumpBox.Font = Enum.Font.Gotham
jumpBox.TextSize = 14
jumpBox.TextColor3 = Color3.new(1,1,1)
jumpBox.BackgroundColor3 = Color3.fromRGB(35,35,45)
Instance.new("UICorner", jumpBox)

-- TOGGLE
local enabled = false
local toggle = Instance.new("TextButton", panel)
toggle.Position = UDim2.new(0.1,0,0.58,0)
toggle.Size = UDim2.new(0.8,0,0,36)
toggle.Text = "OFF"
toggle.Font = Enum.Font.GothamBold
toggle.TextSize = 15
toggle.TextColor3 = Color3.new(1,1,1)
toggle.BackgroundColor3 = Color3.fromRGB(90,90,90)
Instance.new("UICorner", toggle)

-- CERRAR
local close = Instance.new("TextButton", panel)
close.Position = UDim2.new(0.1,0,0.75,0)
close.Size = UDim2.new(0.8,0,0,32)
close.Text = "Cerrar"
close.Font = Enum.Font.Gotham
close.TextSize = 14
close.TextColor3 = Color3.new(1,1,1)
close.BackgroundColor3 = Color3.fromRGB(60,60,70)
Instance.new("UICorner", close)

-- FUNCIONES
toggle.MouseButton1Click:Connect(function()
    enabled = not enabled
    if enabled then
        toggle.Text = "ON"
        toggle.BackgroundColor3 = Color3.fromRGB(140,0,255)
    else
        toggle.Text = "OFF"
        toggle.BackgroundColor3 = Color3.fromRGB(90,90,90)
    end
end)

game:GetService("RunService").Heartbeat:Connect(function()
    if humanoid and enabled then
        local spd = tonumber(speedBox.Text)
        local jmp = tonumber(jumpBox.Text)
        if spd then humanoid.WalkSpeed = spd end
        if jmp then humanoid.JumpPower = jmp end
    end
end)

mini.MouseButton1Click:Connect(function()
    panel.Visible = true
    mini.Visible = false
end)

close.MouseButton1Click:Connect(function()
    panel.Visible = false
    mini.Visible = true
end)

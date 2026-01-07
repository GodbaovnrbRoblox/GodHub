local Players = game:GetService("Players")
local RS = game:GetService("RunService")
local plr = Players.LocalPlayer
local char = plr.Character or plr.CharacterAdded:Wait()
local ui = Instance.new("ScreenGui", plr:WaitForChild("PlayerGui"))

-- Circular toggle
local outer = Instance.new("Frame", ui)
outer.Size = UDim2.new(0,50,0,50)
outer.Position = UDim2.new(0.5, -25, 0.8, -25)
outer.BackgroundColor3 = Color3.fromRGB(50,50,50)
outer.BorderSizePixel = 0
outer.AnchorPoint = Vector2.new(0.5,0.5)
outer.ClipsDescendants = true
outer.Rotation = 0
outer.Visible = true
outer.Name = "ToggleOuter"
outer.BackgroundTransparency = 0.3
outer.AutoButtonColor = true
outer.MouseButton1Click = function()
    inner.Visible = not inner.Visible
    halo.Enabled = inner.Visible
    wings.Enabled = inner.Visible
    godmode = inner.Visible
end

local inner = Instance.new("Frame", outer)
inner.Size = UDim2.new(0,30,0,30)
inner.Position = UDim2.new(0.5, -15,0.5,-15)
inner.BackgroundColor3 = Color3.fromRGB(0,255,255)
inner.BorderSizePixel = 0
inner.Visible = false
inner.AnchorPoint = Vector2.new(0.5,0.5)

-- Halo
local halo = Instance.new("ParticleEmitter", char:WaitForChild("HumanoidRootPart"))
halo.Enabled = false
halo.Rate = 50
halo.Speed = NumberRange.new(2)
halo.Texture = "rbxassetid://243660364"

-- Wings
local wings = Instance.new("ParticleEmitter", char:WaitForChild("HumanoidRootPart"))
wings.Enabled = false
wings.Rate = 20
wings.Texture = "rbxassetid://702095220"

-- Godmode
local godmode = false
RS.Stepped:Connect(function()
    if godmode and char:FindFirstChild("Humanoid") then
        char.Humanoid.Health = char.Humanoid.MaxHealth
    end
end)

-- WORKING MOBILE TP TO CHESTS (BLOX FRUITS)
-- PASTE AND EXECUTE

local player = game.Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local rootPart = character:WaitForChild("HumanoidRootPart")

-- CREATE BUTTON
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = player.PlayerGui
screenGui.ResetOnSpawn = false

local button = Instance.new("TextButton")
button.Size = UDim2.new(0, 160, 0, 70)
button.Position = UDim2.new(0.5, -80, 0.85, -35)
button.Text = "TP"
button.TextSize = 28
button.TextColor3 = Color3.new(1, 1, 1)
button.BackgroundColor3 = Color3.new(1, 0, 0)
button.BackgroundTransparency = 0.2
button.BorderSizePixel = 0
button.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 15)
corner.Parent = button

local cooldown = false

button.MouseButton1Click:Connect(function()
    if cooldown then return end
    cooldown = true
    
    button.BackgroundColor3 = Color3.new(1, 0.5, 0)
    button.Text = "SEARCHING..."
    
    local nearest = nil
    local minDist = 99999
    
    -- FIND CHEST
    for _, v in pairs(workspace:GetChildren()) do
        if v:IsA("Model") and v:FindFirstChild("Handle") then
            local name = v.Name:lower()
            if string.find(name, "chest") or string.find(name, "crate") then
                local dist = (v.Handle.Position - rootPart.Position).Magnitude
                if dist < minDist and dist < 500 then
                    minDist = dist
                    nearest = v
                end
            end
        end
    end
    
    if nearest then
        button.Text = "TELEPORTING..."
        rootPart.CFrame = CFrame.new(nearest.Handle.Position + Vector3.new(0, 3, 0))
        wait(0.1)
        button.BackgroundColor3 = Color3.new(0, 1, 0)
        button.Text = "DONE"
        wait(0.8)
    else
        button.BackgroundColor3 = Color3.new(1, 0, 0)
        button.Text = "NO CHESTS"
        wait(1)
    end
    
    button.BackgroundColor3 = Color3.new(1, 0, 0)
    button.Text = "TP"
    cooldown = false
end)

-- KEY G (for keyboards)
game:GetService("UserInputService").InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.G then
        button.MouseButton1Click:Fire()
    end
end)

print("Ryzen TP loaded! Press red button.")

-- Reno Scripts AFK Hub: Stylish UI with Discord Copy & Minimize
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer

-- Create main ScreenGui
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "RenoScriptsHub"
screenGui.Parent = game:GetService("CoreGui")
screenGui.ResetOnSpawn = false

-- Variables for AFK
local afkEnabled = true
local afkConnection

-- Start AFK loop (from previous script)
local function startAFK()
    afkConnection = spawn(function()
        while afkEnabled and screenGui.Parent do
            if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                local root = player.Character.HumanoidRootPart
                local originalCFrame = root.CFrame
                root.CFrame = originalCFrame + originalCFrame.LookVector * 0.05
                wait(0.05)
                root.CFrame = originalCFrame
            end
            wait(0.95)
        end
    end)
end
startAFK()

-- Main Frame (Full UI)
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Parent = screenGui
mainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
mainFrame.BorderSizePixel = 0
mainFrame.Position = UDim2.new(0.5, -150, 0.5, -100)
mainFrame.Size = UDim2.new(0, 300, 0, 200)
mainFrame.Active = true
mainFrame.Draggable = true

-- Rounded corners for style
local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 12)
corner.Parent = mainFrame

-- Gradient background
local gradient = Instance.new("UIGradient")
gradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(25, 25, 35)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(45, 45, 55))
}
gradient.Rotation = 45
gradient.Parent = mainFrame

-- Title: "Reno Scripts"
local title = Instance.new("TextLabel")
title.Name = "Title"
title.Parent = mainFrame
title.BackgroundTransparency = 1
title.Position = UDim2.new(0, 10, 0, 10)
title.Size = UDim2.new(1, -50, 0, 30)
title.Font = Enum.Font.GothamBold
title.Text = "Reno Scripts"
title.TextColor3 = Color3.fromRGB(0, 255, 150)
title.TextSize = 24
title.TextXAlignment = Enum.TextXAlignment.Left

-- Minimize Button
local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Name = "MinimizeBtn"
minimizeBtn.Parent = mainFrame
minimizeBtn.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
minimizeBtn.BorderSizePixel = 0
minimizeBtn.Position = UDim2.new(1, -30, 0, 10)
minimizeBtn.Size = UDim2.new(0, 20, 0, 20)
minimizeBtn.Font = Enum.Font.GothamBold
minimizeBtn.Text = "-"
minimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minimizeBtn.TextSize = 16

local minCorner = Instance.new("UICorner")
minCorner.CornerRadius = UDim.new(0, 4)
minCorner.Parent = minimizeBtn

-- Welcome Message
local welcome = Instance.new("TextLabel")
welcome.Name = "Welcome"
welcome.Parent = mainFrame
welcome.BackgroundTransparency = 1
welcome.Position = UDim2.new(0, 10, 0, 45)
welcome.Size = UDim2.new(1, -20, 0, 30)
welcome.Font = Enum.Font.Gotham
welcome.Text = "Welcome to Reno Scripts! Stay AFK safely."
welcome.TextColor3 = Color3.fromRGB(200, 200, 200)
welcome.TextSize = 14
welcome.TextWrapped = true

-- AFK Toggle Button
local afkToggle = Instance.new("TextButton")
afkToggle.Name = "AFKToggle"
afkToggle.Parent = mainFrame
afkToggle.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
afkToggle.BorderSizePixel = 0
afkToggle.Position = UDim2.new(0, 10, 0, 80)
afkToggle.Size = UDim2.new(1, -20, 0, 30)
afkToggle.Font = Enum.Font.GothamSemibold
afkToggle.Text = "AFK: ON (Every 1s, No Jump)"
afkToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
afkToggle.TextSize = 14

local afkCorner = Instance.new("UICorner")
afkCorner.CornerRadius = UDim.new(0, 6)
afkCorner.Parent = afkToggle

afkToggle.MouseButton1Click:Connect(function()
    afkEnabled = not afkEnabled
    if afkEnabled then
        startAFK()
        afkToggle.Text = "AFK: ON (Every 1s, No Jump)"
        afkToggle.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
    else
        if afkConnection then
            afkConnection = nil
        end
        afkToggle.Text = "AFK: OFF"
        afkToggle.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
    end
end)

-- Discord Button
local discordBtn = Instance.new("TextButton")
discordBtn.Name = "DiscordBtn"
discordBtn.Parent = mainFrame
discordBtn.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
discordBtn.BorderSizePixel = 0
discordBtn.Position = UDim2.new(0, 10, 0, 120)
discordBtn.Size = UDim2.new(1, -20, 0, 40)
discordBtn.Font = Enum.Font.GothamSemibold
discordBtn.Text = "Join Discord"
discordBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
discordBtn.TextSize = 16

local discCorner = Instance.new("UICorner")
discCorner.CornerRadius = UDim.new(0, 6)
discCorner.Parent = discordBtn

-- Discord Click Logic (Copy to clipboard)
discordBtn.MouseButton1Click:Connect(function()
    local link = "https://discord.gg/gJCtp7Rc"
    setclipboard(link)  -- Copies to clipboard (works in most executors)
    discordBtn.Text = "Copied!"
    discordBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
    
    wait(1)  -- 1 second delay
    discordBtn.Text = "Join Discord"
    discordBtn.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
end)

-- Minimize Logic
local miniCircle = nil
minimizeBtn.MouseButton1Click:Connect(function()
    mainFrame.Visible = false
    
    -- Create minimized circle
    miniCircle = Instance.new("Frame")
    miniCircle.Name = "MiniCircle"
    miniCircle.Parent = screenGui
    miniCircle.BackgroundColor3 = Color3.fromRGB(0, 255, 150)
    miniCircle.BorderSizePixel = 0
    miniCircle.Position = UDim2.new(0.5, -15, 0.5, -15)
    miniCircle.Size = UDim2.new(0, 30, 0, 30)
    miniCircle.Active = true
    miniCircle.Draggable = true
    
    local circleCorner = Instance.new("UICorner")
    circleCorner.CornerRadius = UDim.new(1, 0)  -- Full circle
    circleCorner.Parent = miniCircle
    
    local akLabel = Instance.new("TextLabel")
    akLabel.Parent = miniCircle
    akLabel.BackgroundTransparency = 1
    akLabel.Position = UDim2.new(0, 0, 0, 0)
    akLabel.Size = UDim2.new(1, 0, 1, 0)
    akLabel.Font = Enum.Font.GothamBold
    akLabel.Text = "AK"
    akLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
    akLabel.TextSize = 12
    akLabel.TextScaled = true
    
    -- Click circle to restore
    miniCircle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            mainFrame.Visible = true
            miniCircle:Destroy()
        end
    end)
end)

-- Close button (optional, top-right X)
local closeBtn = Instance.new("TextButton")
closeBtn.Name = "CloseBtn"
closeBtn.Parent = mainFrame
closeBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
closeBtn.BorderSizePixel = 0
closeBtn.Position = UDim2.new(1, -25, 0, 5)
closeBtn.Size = UDim2.new(0, 20, 0, 20)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Text = "X"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.TextSize = 14

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 4)
closeCorner.Parent = closeBtn

closeBtn.MouseButton1Click:Connect(function()
    afkEnabled = false
    screenGui:Destroy()
    print("Reno Scripts Hub closed.")
end)

print("Reno Scripts Hub loaded! AFK active. Join Discord for updates: https://discord.gg/gJCtp7Rc")

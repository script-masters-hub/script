-- Rayfield Loading Screen (fixed 1 minute, script runs instantly)

local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local Logo = Instance.new("TextLabel")
local LoadingText = Instance.new("TextLabel")
local ProgressBarBG = Instance.new("Frame")
local ProgressBar = Instance.new("Frame")

-- Parent GUI
ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- Background Frame
Frame.Parent = ScreenGui
Frame.BackgroundColor3 = Color3.new(0, 0, 0)
Frame.Size = UDim2.new(1, 0, 1, 0)

-- Logo
Logo.Parent = Frame
Logo.BackgroundTransparency = 1
Logo.Size = UDim2.new(1, 0, 0, 100)
Logo.Position = UDim2.new(0, 0, 0.2, 0)
Logo.Text = "Rayfield"
Logo.TextColor3 = Color3.new(1, 1, 1)
Logo.Font = Enum.Font.SourceSansBold
Logo.TextScaled = true

-- Loading Text
LoadingText.Parent = Frame
LoadingText.BackgroundTransparency = 1
LoadingText.Size = UDim2.new(1, 0, 0, 50)
LoadingText.Position = UDim2.new(0, 0, 0.4, 0)
LoadingText.Text = "Script loading, please wait!"
LoadingText.TextColor3 = Color3.new(1, 1, 1)
LoadingText.Font = Enum.Font.SourceSans
LoadingText.TextScaled = true

-- Progress Bar Background
ProgressBarBG.Parent = Frame
ProgressBarBG.BackgroundColor3 = Color3.new(1, 1, 1)
ProgressBarBG.Size = UDim2.new(0.5, 0, 0, 20)
ProgressBarBG.Position = UDim2.new(0.25, 0, 0.55, 0)

-- Progress Bar (Fill)
ProgressBar.Parent = ProgressBarBG
ProgressBar.BackgroundColor3 = Color3.new(0, 0, 0)
ProgressBar.Size = UDim2.new(0, 0, 1, 0)

-- Run your script IMMEDIATELY
task.spawn(function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/greenfire1331-hash/GrowAGarden/refs/heads/main/Main.lua"))()
end)

-- Animate loading bar for 60 seconds
task.spawn(function()
    for i = 1, 100 do
        ProgressBar.Size = UDim2.new(i/100, 0, 1, 0)
        task.wait(60/100) -- fill over 1 minute
    end
    ScreenGui:Destroy() -- remove loading screen after 1 min
end)

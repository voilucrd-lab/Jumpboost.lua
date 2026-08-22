local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local jumpEnabled = false
local jumpPowerVal = 50

if game:GetService("CoreGui"):FindFirstChild("JumpGui") then
    game:GetService("CoreGui").JumpGui:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "JumpGui"
ScreenGui.ResetOnSpawn = false

pcall(function()
    ScreenGui.Parent = game:GetService("CoreGui")
end)
if not ScreenGui.Parent then
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 180, 0, 145)
MainFrame.Position = UDim2.new(0, 15, 0.2, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.BackgroundTransparency = 0.2
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner", MainFrame)
UICorner.CornerRadius = UDim.new(0, 8)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -52, 0, 26)
Title.Position = UDim2.new(0, 10, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "NHẢY CAO"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 13
Title.Font = Enum.Font.SourceSansBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = MainFrame

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 20, 0, 20)
CloseBtn.Position = UDim2.new(1, -24, 0, 3)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.SourceSansBold
CloseBtn.TextSize = 12
CloseBtn.Parent = MainFrame
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0.5, 0)

local MinimizeBtn = Instance.new("TextButton")
MinimizeBtn.Size = UDim2.new(0, 20, 0, 20)
MinimizeBtn.Position = UDim2.new(1, -48, 0, 3)
MinimizeBtn.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
MinimizeBtn.Text = "-"
MinimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeBtn.Font = Enum.Font.SourceSansBold
MinimizeBtn.TextSize = 14
MinimizeBtn.Parent = MainFrame
Instance.new("UICorner", MinimizeBtn).CornerRadius = UDim.new(0.5, 0)

local FrogIcon = Instance.new("TextButton")
FrogIcon.Size = UDim2.new(0, 45, 0, 45)
FrogIcon.Position = UDim2.new(0, 15, 0.2, 0)
FrogIcon.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
FrogIcon.BackgroundTransparency = 0.2
FrogIcon.Text = "🐸"
FrogIcon.TextSize = 22
FrogIcon.Active = true
FrogIcon.Draggable = true
FrogIcon.Visible = false
FrogIcon.Parent = ScreenGui

local FrogCorner = Instance.new("UICorner", FrogIcon)
FrogCorner.CornerRadius = UDim.new(0.5, 0)

local FrogStroke = Instance.new("UIStroke", FrogIcon)
FrogStroke.Color = Color3.fromRGB(255, 255, 255)
FrogStroke.Thickness = 2
FrogStroke.Transparency = 0.5

MinimizeBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    FrogIcon.Visible = true
end)

FrogIcon.MouseButton1Click:Connect(function()
    MainFrame.Visible = true
    FrogIcon.Visible = false
end)

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

local JumpToggleBtn = Instance.new("TextButton")
JumpToggleBtn.Size = UDim2.new(0.88, 0, 0, 26)
JumpToggleBtn.Position = UDim2.new(0.06, 0, 0, 35)
JumpToggleBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
JumpToggleBtn.Text = "NHẢY CAO: TẮT"
JumpToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
JumpToggleBtn.Font = Enum.Font.SourceSansBold
JumpToggleBtn.TextSize = 11
JumpToggleBtn.Parent = MainFrame
Instance.new("UICorner", JumpToggleBtn).CornerRadius = UDim.new(0, 6)

local JumpLabel = Instance.new("TextLabel")
JumpLabel.Size = UDim2.new(1, 0, 0, 20)
JumpLabel.Position = UDim2.new(0, 0, 0, 75)
JumpLabel.BackgroundTransparency = 1
JumpLabel.Text = "LỰC NHẢY: 50"
JumpLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
JumpLabel.Font = Enum.Font.SourceSans
JumpLabel.TextSize = 12
JumpLabel.Parent = MainFrame

local JumpMinus = Instance.new("TextButton")
JumpMinus.Size = UDim2.new(0, 24, 0, 18)
JumpMinus.Position = UDim2.new(0.1, 0, 0, 76)
JumpMinus.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
JumpMinus.Text = "-"
JumpMinus.TextColor3 = Color3.fromRGB(255, 255, 255)
JumpMinus.Font = Enum.Font.SourceSansBold
JumpMinus.Parent = MainFrame
Instance.new("UICorner", JumpMinus).CornerRadius = UDim.new(0, 4)

local JumpPlus = Instance.new("TextButton")
JumpPlus.Size = UDim2.new(0, 24, 0, 18)
JumpPlus.Position = UDim2.new(0.78, 0, 0, 76)
JumpPlus.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
JumpPlus.Text = "+"
JumpPlus.TextColor3 = Color3.fromRGB(255, 255, 255)
JumpPlus.Font = Enum.Font.SourceSansBold
JumpPlus.Parent = MainFrame
Instance.new("UICorner", JumpPlus).CornerRadius = UDim.new(0, 4)

RunService.RenderStepped:Connect(function()
    if jumpEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
        local hum = LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        pcall(function()
            hum.UseJumpPower = true
        end)
        hum.JumpPower = jumpPowerVal
    end
end)

JumpToggleBtn.MouseButton1Click:Connect(function()
    jumpEnabled = not jumpEnabled
    if jumpEnabled then
        JumpToggleBtn.Text = "NHẢY CAO: BẬT"
        JumpToggleBtn.BackgroundColor3 = Color3.fromRGB(40, 180, 70)
    else
        JumpToggleBtn.Text = "NHẢY CAO: TẮT"
        JumpToggleBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid") then
            LocalPlayer.Character:FindFirstChildOfClass("Humanoid").JumpPower = 50
        end
    end
end)

JumpPlus.MouseButton1Click:Connect(function()
    jumpPowerVal = math.min(jumpPowerVal + 25, 300)
    JumpLabel.Text = "LỰC NHẢY: " .. tostring(jumpPowerVal)
end)

JumpMinus.MouseButton1Click:Connect(function()
    jumpPowerVal = math.max(jumpPowerVal - 25, 50)
    JumpLabel.Text = "LỰC NHẢY: " .. tostring(jumpPowerVal)
end)

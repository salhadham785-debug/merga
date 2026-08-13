-- [[ Pro Merge GUI & Remote Finder for Delta ]] --
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer
local PlayerGui = player:WaitForChild("PlayerGui")

-- تنظيف أي واجهة قديمة لمنع التكرار
if PlayerGui:FindFirstChild("MegaMergePro") then
    PlayerGui.MegaMergePro:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MegaMergePro"
ScreenGui.Parent = PlayerGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 260, 0, 180)
MainFrame.Position = UDim2.new(0.5, -130, 0.4, -90)
MainFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner", MainFrame)
UICorner.CornerRadius = UDim.new(0, 12)

-- عنوان الواجهة
local Title = Instance.new("TextLabel", MainFrame)
Title.Size = UDim2.new(1, -70, 0, 35)
Title.Position = UDim2.new(0, 10, 0, 5)
Title.BackgroundTransparency = 1
Title.Text = "Mega Armor Auto-Merge"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 13
Title.Font = Enum.Font.GothamBold

-- زر الإغلاق (X)
local CloseBtn = Instance.new("TextButton", MainFrame)
CloseBtn.Size = UDim2.new(0, 25, 0, 25)
CloseBtn.Position = UDim2.new(1, -30, 0, 5)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
CloseBtn.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 6)

-- زر التكبير (+)
local ScalePlus = Instance.new("TextButton", MainFrame)
ScalePlus.Size = UDim2.new(0, 25, 0, 25)
ScalePlus.Position = UDim2.new(1, -60, 0, 5)
ScalePlus.Text = "+"
ScalePlus.TextColor3 = Color3.fromRGB(255, 255, 255)
ScalePlus.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
ScalePlus.MouseButton1Click:Connect(function() MainFrame.Size = MainFrame.Size + UDim2.new(0, 30, 0, 30) end)
Instance.new("UICorner", ScalePlus).CornerRadius = UDim.new(0, 6)

-- زر التصغير (-)
local ScaleMinus = Instance.new("TextButton", MainFrame)
ScaleMinus.Size = UDim2.new(0, 25, 0, 25)
ScaleMinus.Position = UDim2.new(1, -90, 0, 5)
ScaleMinus.Text = "-"
ScaleMinus.TextColor3 = Color3.fromRGB(255, 255, 255)
ScaleMinus.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
ScaleMinus.MouseButton1Click:Connect(function() MainFrame.Size = MainFrame.Size - UDim2.new(0, 30, 0, 30) end)
Instance.new("UICorner", ScaleMinus).CornerRadius = UDim.new(0, 6)

-- زر التشغيل (Auto Merge Toggle)
local ToggleButton = Instance.new("TextButton", MainFrame)
ToggleButton.Size = UDim2.new(0.9, 0, 0, 45)
ToggleButton.Position = UDim2.new(0.05, 0, 0.3, 0)
ToggleButton.Text = "Auto Merge: OFF"
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.TextSize = 15
ToggleButton.Font = Enum.Font.GothamBold
ToggleButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
Instance.new("UICorner", ToggleButton).CornerRadius = UDim.new(0, 8)

-- شاشة صغيرة لعرض الحالة (Status Label)
local StatusLabel = Instance.new("TextLabel", MainFrame)
StatusLabel.Size = UDim2.new(0.9, 0, 0, 40)
StatusLabel.Position = UDim2.new(0.05, 0, 0.62, 0)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "Status: Waiting to start..."
StatusLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
StatusLabel.TextSize = 11
StatusLabel.Font = Enum.Font.Code
StatusLabel.TextWrapped = true

local autoMergeRunning = false

ToggleButton.MouseButton1Click:Connect(function()
    autoMergeRunning = not autoMergeRunning
    if autoMergeRunning then
        ToggleButton.Text = "Auto Merge: ON"
        ToggleButton.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
        StatusLabel.Text = "Status: Scanning units & Remotes..."
    else
        ToggleButton.Text = "Auto Merge: OFF"
        ToggleButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
        StatusLabel.Text = "Status: Stopped."
    end
end)

-- محرك البحث والفحص الداخلي
task.spawn(function()
    while true do
        if autoMergeRunning then
            pcall(function()
                -- البحث عن أي RemoteEvent في اللعبة قد يكون مسؤولاً عن الدمج أو الشراء
                for _, v in pairs(ReplicatedStorage:GetDescendants()) do
                    if v:IsA("RemoteEvent") or v:IsA("RemoteFunction") then
                        local nameLower = v.Name:lower()
                        if nameLower:find("merge") or nameLower:find("unit") or nameLower:find("buy") or nameLower:find("spawn") then
                            StatusLabel.Text = "Found Remote: " .. v.Name
                        end
                    end
                end
            end)
        end
        task.wait(2)
    end
end)

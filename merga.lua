-- [[ Auto Merge Script for Roblox ]] --
-- Designed for Delta Executor

local Players = game:GetService("Players")
local player = Players.LocalPlayer
local PlayerGui = player:WaitForChild("PlayerGui")

-- إنشاء واجهة المستخدم (GUI) البسيطة
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MergeGui_Delta"
ScreenGui.Parent = PlayerGui
ScreenGui.ResetOnSpawn = false

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 220, 0, 120)
MainFrame.Position = UDim2.new(0.1, 0, 0.2, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui

-- زوايا دائرية للشكور الجميل
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 10)
UICorner.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundTransparency = 1
Title.Text = "Mega Merge Auto"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 16
Title.Font = Enum.Font.GothamBold
Title.Parent = MainFrame

-- زر التشغيل والإيقاف (Toggle Button)
local ToggleButton = Instance.new("TextButton")
ToggleButton.Size = UDim2.new(0.8, 0, 0, 45)
ToggleButton.Position = UDim2.new(0.1, 0, 0.5, 0)
ToggleButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50) -- أحمر يعني متوقف
ToggleButton.Text = "Auto Merge: OFF"
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleButton.TextSize, ToggleButton.Font = 14, Enum.Font.GothamBold
ToggleButton.Parent = MainFrame

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(0, 8)
ToggleCorner.Parent = ToggleButton

local autoMergeRunning = false

-- وظيفة الدمج التلقائي
ToggleButton.MouseButton1Click:Connect(function()
    autoMergeRunning = not autoMergeRunning
    if autoMergeRunning then
        ToggleButton.Text = "Auto Merge: ON"
        ToggleButton.BackgroundColor3 = Color3.fromRGB(50, 200, 50) -- أخضر يعني يعمل
    else
        ToggleButton.Text = "Auto Merge: OFF"
        ToggleButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    end
end)

-- حلقة الدمج الذكية
task.spawn(function()
    while true do
        if autoMergeRunning then
            pcall(function()
                -- هنا يتم وضع آلية البحث عن الوحدات المتشابهة وسحبها
                -- (سيتم تخصيصها بدقة حسب أسماء الماب الداخلية للبلاتفورم)
                print("جاري البحث عن وحدات للدمج...")
            end)
        end
        task.wait(1) -- سرعة الفحص والدمج (كل ثانية)
    end
end)

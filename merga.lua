local Players = game:GetService("Players")
local player = Players.LocalPlayer
local PlayerGui = player:WaitForChild("PlayerGui")

-- إنشاء الواجهة الأساسية
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MegaMergePro"
ScreenGui.Parent = PlayerGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 250, 0, 160)
MainFrame.Position = UDim2.new(0.5, -125, 0.5, -80)
MainFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
MainFrame.Active = true
MainFrame.Draggable = true -- تقدر تحرك الواجهة بإصبعك
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner", MainFrame)
UICorner.CornerRadius = UDim.new(0, 10)

-- زر الإغلاق (X)
local CloseBtn = Instance.new("TextButton", MainFrame)
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -35, 0, 5)
CloseBtn.Text = "X"
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
CloseBtn.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)

-- أزرار التحكم في الحجم (+ / -)
local ScaleBtnPlus = Instance.new("TextButton", MainFrame)
ScaleBtnPlus.Size = UDim2.new(0, 30, 0, 30)
ScaleBtnPlus.Position = UDim2.new(0, 5, 0, 5)
ScaleBtnPlus.Text = "+"
ScaleBtnPlus.MouseButton1Click:Connect(function() MainFrame.Size = MainFrame.Size + UDim2.new(0, 20, 0, 20) end)

local ScaleBtnMinus = Instance.new("TextButton", MainFrame)
ScaleBtnMinus.Size = UDim2.new(0, 30, 0, 30)
ScaleBtnMinus.Position = UDim2.new(0, 40, 5, 5)
ScaleBtnMinus.Text = "-"
ScaleBtnMinus.MouseButton1Click:Connect(function() MainFrame.Size = MainFrame.Size - UDim2.new(0, 20, 0, 20) end)

-- زر التشغيل
local ToggleButton = Instance.new("TextButton", MainFrame)
ToggleButton.Size = UDim2.new(0.8, 0, 0, 50)
ToggleButton.Position = UDim2.new(0.1, 0, 0.4, 0)
ToggleButton.Text = "Auto Merge: OFF"
ToggleButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
ToggleButton.TextColor3 = Color3.new(1,1,1)

local autoMerge = false
ToggleButton.MouseButton1Click:Connect(function()
    autoMerge = not autoMerge
    ToggleButton.Text = autoMerge and "Auto Merge: ON" or "Auto Merge: OFF"
    ToggleButton.BackgroundColor3 = autoMerge and Color3.fromRGB(50, 200, 50) or Color3.fromRGB(50, 50, 50)
end)

-- حلقة الدمج (المحرك)
task.spawn(function()
    while true do
        if autoMerge then
            -- هنا الكود الأساسي للدمج (سيتم تحديثه بناءً على طريقة تعامل اللعبة مع العساكر)
            print("دمج تلقائي...")
        end
        task.wait(1)
    end
end)

-- Qoti Hub: Pro Missile Control
-- Created by: Ab_aste

local Player = game.Players.LocalPlayer
local Mouse = Player:GetMouse()
local RunService = game:GetService("RunService")
local Camera = workspace.CurrentCamera

local SelectedPart = nil
local IsFlying = false
local Connection = nil

-- إنشاء الزر الدائري الصغير (فوق يمين)
local ScreenGui = Instance.new("ScreenGui", Player.PlayerGui)
local CircleBtn = Instance.new("TextButton", ScreenGui)
local UICorner = Instance.new("UICorner", CircleBtn)

CircleBtn.Size = UDim2.new(0, 30, 0, 30)
CircleBtn.Position = UDim2.new(1, -40, 0, 10)
CircleBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
CircleBtn.Text = ""
UICorner.CornerRadius = UDim.new(1, 0)

-- وظيفة تحديد الصاروخ باللمس
Mouse.Button1Down:Connect(function()
    if Mouse.Target and not IsFlying then
        SelectedPart = Mouse.Target
        CircleBtn.BackgroundColor3 = Color3.fromRGB(0, 255, 0) -- أخضر يعني جاهز
    end
end)

-- وظيفة الطيران والـ Fling
CircleBtn.MouseButton1Click:Connect(function()
    if IsFlying then
        -- إيقاف الطيران
        IsFlying = false
        CircleBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
        if Connection then Connection:Disconnect() end
        Camera.CameraSubject = Player.Character.Humanoid
        Player.Character.HumanoidRootPart.Anchored = false
    elseif SelectedPart then
        -- بدء الطيران
        IsFlying = true
        CircleBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
        Player.Character.HumanoidRootPart.Anchored = true
        
        Connection = RunService.RenderStepped:Connect(function()
            if SelectedPart and IsFlying then
                -- التحكم بالاتجاه
                SelectedPart.CFrame = CFrame.new(SelectedPart.Position, Mouse.Hit.p)
                SelectedPart.Velocity = SelectedPart.CFrame.LookVector * 300 -- سرعة طيران
                
                -- خاصية الـ Fling (دوران سريع جداً لضرب اللاعبين)
                SelectedPart.RotVelocity = Vector3.new(5000, 5000, 5000) 
                
                -- الكاميرا تتبع الصاروخ
                Camera.CameraSubject = SelectedPart
            end
        end)
    end
end)

-- hxkanbest | Steal a Brainrot - Sıfırdan TP Steal (TP Logo)
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local LP = Players.LocalPlayer

-- Eski GUI varsa temizle
if CoreGui:FindFirstChild("hxkanbest_SAB") then
    CoreGui.hxkanbest_SAB:Destroy()
end

-- 1. ANA GUI OLUŞTURMA
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "hxkanbest_SAB"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 999
ScreenGui.Parent = CoreGui

-- 2. TP LOGOSU (Sol Alt Köşe)
local TPLogo = Instance.new("TextButton")
TPLogo.Size = UDim2.new(0, 55, 0, 55)
TPLogo.Position = UDim2.new(0, 20, 1, -75)
TPLogo.BackgroundColor3 = Color3.fromRGB(12, 12, 12)
TPLogo.Text = "TP"
TPLogo.TextColor3 = Color3.fromRGB(255, 30, 30)
TPLogo.TextSize = 22
TPLogo.Font = Enum.Font.GothamBold
TPLogo.AutoButtonColor = false
TPLogo.Parent = ScreenGui
Instance.new("UICorner", TPLogo).CornerRadius = UDim.new(1, 0)
local TPStroke = Instance.new("UIStroke", TPLogo)
TPStroke.Color = Color3.fromRGB(200, 20, 20)
TPStroke.Thickness = 2.5

-- 3. TEK BUTONLUK MENÜ
local MenuFrame = Instance.new("Frame")
MenuFrame.Size = UDim2.new(0, 200, 0, 80)
MenuFrame.Position = UDim2.new(0, 85, 1, -85) -- TP logosunun hemen yanında
MenuFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MenuFrame.BorderSizePixel = 0
MenuFrame.Visible = false
MenuFrame.Parent = ScreenGui
Instance.new("UICorner", MenuFrame).CornerRadius = UDim.new(0, 10)
local MenuStroke = Instance.new("UIStroke", MenuFrame)
MenuStroke.Color = Color3.fromRGB(200, 20, 20)
MenuStroke.Thickness = 2

-- TP STEAL BUTONU
local TPButton = Instance.new("TextButton")
TPButton.Size = UDim2.new(1, -20, 0, 50)
TPButton.Position = UDim2.new(0, 10, 0, 15)
TPButton.BackgroundColor3 = Color3.fromRGB(180, 15, 15)
TPButton.Text = "⚡ TP STEAL"
TPButton.TextColor3 = Color3.fromRGB(255, 255, 255)
TPButton.Font = Enum.Font.GothamBold
TPButton.TextSize = 16
TPButton.Parent = MenuFrame
Instance.new("UICorner", TPButton).CornerRadius = UDim.new(0, 8)
local BtnStroke = Instance.new("UIStroke", TPButton)
BtnStroke.Color = Color3.fromRGB(255, 100, 100)
BtnStroke.Thickness = 1.5

-- 4. MANTIK (LOGIC)
-- Menüyü Aç/Kapat
TPLogo.MouseButton1Click:Connect(function()
    MenuFrame.Visible = not MenuFrame.Visible
end)

-- En Yakın Brainrot'u Bulma Fonksiyonu
local function getClosestBrainrot()
    local closestTarget = nil
    local shortestDistance = math.huge
    local char = LP.Character
    if not char then return nil end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return nil end

    -- Workspace içindeki tüm objeleri tara
    for _, obj in pairs(workspace:GetDescendants()) do
        -- Eğer objede Humanoid varsa ve oyuncu değilse (Brainrot'lardır)
        if obj:IsA("Model") and obj:FindFirstChild("Humanoid") then
            if not Players:GetPlayerFromCharacter(obj) then
                local root = obj:FindFirstChild("HumanoidRootPart") or obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")
                if root then
                    local distance = (root.Position - hrp.Position).Magnitude
                    if distance < shortestDistance then
                        shortestDistance = distance
                        closestTarget = root
                    end
                end
            end
        end
    end
    return closestTarget
end

-- Işınlanma Fonksiyonu
TPButton.MouseButton1Click:Connect(function()
    local target = getClosestBrainrot()
    if target then
        local char = LP.Character
        if char and char:FindFirstChild("HumanoidRootPart") then
            TPButton.Text = "⚡ Işınlanılıyor..."
            char.HumanoidRootPart.CFrame = target.CFrame * CFrame.new(0, 3, 0) -- Hedefin 3 metre üstüne ışınlan
            task.wait(0.5)
            TPButton.Text = "✅ Çalma Zamanı!"
            task.wait(1.5)
            TPButton.Text = "⚡ TP STEAL"
        end
    else
        TPButton.Text = "❌ Brainrot Bulunamadı!"
        task.wait(1.5)
        TPButton.Text = "⚡ TP STEAL"
    end
end)

-- TP Logosu Animasyonu (Nabız)
task.spawn(function()
    while ScreenGui.Parent do
        TweenService:Create(TPStroke, TweenInfo.new(0.8, Enum.EasingStyle.Sine), {Thickness = 5}):Play()
        task.wait(0.8)
        TweenService:Create(TPStroke, TweenInfo.new(0.8, Enum.EasingStyle.Sine), {Thickness = 2.5}):Play()
        task.wait(0.8)
    end
end)

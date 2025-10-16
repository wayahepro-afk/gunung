--// 🏔️ Auto Summit Script (5 Checkpoint)
--// Delta Executor | UI ringan + Delay Setting + Minimize/Close
--// By ChatGPT (GPT-5 Edition)

if game.CoreGui:FindFirstChild("SummitGUI") then
    game.CoreGui.SummitGUI:Destroy()
end

local gui = Instance.new("ScreenGui")
gui.Name = "SummitGUI"
gui.Parent = game.CoreGui
gui.ResetOnSpawn = false

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 220, 0, 150)
frame.Position = UDim2.new(0.5, -110, 0.5, -75)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
frame.BorderSizePixel = 2
frame.Active = true
frame.Draggable = true
frame.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -60, 0, 30)
title.Position = UDim2.new(0, 10, 0, 0)
title.Text = "Auto Summit"
title.TextColor3 = Color3.new(1, 1, 1)
title.Font = Enum.Font.SourceSansBold
title.BackgroundTransparency = 1
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = frame

local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Size = UDim2.new(0, 25, 0, 25)
minimizeBtn.Position = UDim2.new(1, -55, 0, 3)
minimizeBtn.Text = "-"
minimizeBtn.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
minimizeBtn.TextColor3 = Color3.new(1,1,1)
minimizeBtn.Font = Enum.Font.SourceSansBold
minimizeBtn.Parent = frame

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 25, 0, 25)
closeBtn.Position = UDim2.new(1, -28, 0, 3)
closeBtn.Text = "X"
closeBtn.BackgroundColor3 = Color3.fromRGB(150, 50, 50)
closeBtn.TextColor3 = Color3.new(1,1,1)
closeBtn.Font = Enum.Font.SourceSansBold
closeBtn.Parent = frame

local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0.8, 0, 0, 30)
toggleBtn.Position = UDim2.new(0.1, 0, 0.3, 0)
toggleBtn.Text = "Start"
toggleBtn.BackgroundColor3 = Color3.fromRGB(40, 120, 40)
toggleBtn.TextColor3 = Color3.new(1,1,1)
toggleBtn.Font = Enum.Font.SourceSansBold
toggleBtn.Parent = frame

local delayBox = Instance.new("TextBox")
delayBox.Size = UDim2.new(0.8, 0, 0, 25)
delayBox.Position = UDim2.new(0.1, 0, 0.55, 0)
delayBox.PlaceholderText = "Delay antar CP (detik)"
delayBox.Text = "1.5"
delayBox.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
delayBox.TextColor3 = Color3.new(1, 1, 1)
delayBox.Font = Enum.Font.SourceSans
delayBox.Parent = frame

local statusLbl = Instance.new("TextLabel")
statusLbl.Size = UDim2.new(1, 0, 0, 25)
statusLbl.Position = UDim2.new(0, 0, 0.8, 0)
statusLbl.Text = "Status: Idle"
statusLbl.TextColor3 = Color3.new(1, 1, 1)
statusLbl.Font = Enum.Font.SourceSans
statusLbl.BackgroundTransparency = 1
statusLbl.Parent = frame

-- ✅ Urutan Checkpoints (Dari Dasar Gunung → Puncak)
-- Isi koordinat Vector3(x, y, z) sesuai posisi di map kamu.
local checkpoints = {
    Vector3.new(-418.4,249.2,787.1),  -- CP1 : Titik awal / Basecamp
    Vector3.new(-327.7,388.2,526.4),  -- CP2 : Jalan awal tanjakan
    Vector3.new(293.9,429.8,495.3),  -- CP3 : Pos batu besar
    Vector3.new(323.8,490.2,364.6),  -- CP4 : Tanjakan curam
    Vector3.new(233.5,314.2,-144.3),  -- CP5 : Pohon besar / area tengah
    Vector3.new(-611.7,904.9,-554.5),  -- CP6 : Tebing kecil
}

-- Fungsi teleport
local function tpTo(pos)
    local player = game.Players.LocalPlayer
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        player.Character.HumanoidRootPart.CFrame = CFrame.new(pos)
    end
end

local running = false
local minimized = false

local function autoSummit()
    while running do
        local delayValue = tonumber(delayBox.Text) or 1.5
        for i, cp in ipairs(checkpoints) do
            if not running then break end
            statusLbl.Text = "Status: Menuju CP " .. i
            tpTo(cp)
            task.wait(delayValue)
        end
        statusLbl.Text = "Status: Selesai ✅"
        running = false
        toggleBtn.Text = "Start"
        toggleBtn.BackgroundColor3 = Color3.fromRGB(40, 120, 40)
    end
end

toggleBtn.MouseButton1Click:Connect(function()
    running = not running
    if running then
        toggleBtn.Text = "Stop"
        toggleBtn.BackgroundColor3 = Color3.fromRGB(180, 50, 50)
        statusLbl.Text = "Status: Jalan..."
        task.spawn(autoSummit)
    else
        toggleBtn.Text = "Start"
        toggleBtn.BackgroundColor3 = Color3.fromRGB(40, 120, 40)
        statusLbl.Text = "Status: Dihentikan"
    end
end)

minimizeBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    for _, v in ipairs(frame:GetChildren()) do
        if v ~= title and v ~= minimizeBtn and v ~= closeBtn then
            v.Visible = not minimized
        end
    end
    frame.Size = minimized and UDim2.new(0, 220, 0, 35) or UDim2.new(0, 220, 0, 150)
end)

closeBtn.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

print("✅ Auto Summit GUI (Delay + Minimize + Urutan CP) berhasil dimuat.")
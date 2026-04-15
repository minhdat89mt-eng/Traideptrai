-- SCRIPT TROLL BẠN THÂN - CỰC MẠNH
local Player = game.Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- 1. Tạo Giao diện hù dọa
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "Surprise"
ScreenGui.Parent = PlayerGui
ScreenGui.IgnoreGuiInset = true
ScreenGui.DisplayOrder = 999 -- Đảm bảo đè lên mọi thứ khác

-- Hình ảnh kinh dị (Ảnh mặt quỷ cực ám ảnh)
local ImageLabel = Instance.new("ImageLabel")
ImageLabel.Size = UDim2.new(1.2, 0, 1.2, 0) -- Hơi to hơn màn hình để rung lắc không lộ viền
ImageLabel.Position = UDim2.new(-0.1, 0, -0.1, 0)
ImageLabel.Image = "rbxassetid://15264871408" -- ID mặt quỷ kinh điển
ImageLabel.BackgroundTransparency = 1
ImageLabel.ZIndex = 1
ImageLabel.Visible = false
ImageLabel.Parent = ScreenGui

-- 3. Dòng chữ (Chữ đỏ như máu)
local TextLabel = Instance.new("TextLabel")
TextLabel.Size = UDim2.new(1, 0, 0.3, 0)
TextLabel.Position = UDim2.new(0, 0, 0.7, 0) -- Nằm phía dưới màn hình
TextLabel.Text = "TRAI CẶC LỒN"
TextLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
TextLabel.TextStrokeTransparency = 0
TextLabel.TextScaled = true
TextLabel.Font = Enum.Font.Creepster -- Font chữ kinh dị
TextLabel.BackgroundTransparency = 1
TextLabel.ZIndex = 2
TextLabel.Visible = false
TextLabel.Parent = ScreenGui

-- 2. Âm thanh (High Volume)
local Sound1 = Instance.new("Sound")
Sound1.SoundId = "rbxassetid://15623030234" -- Tiếng hét chói tai (Loud Screech)
Sound1.Volume = 10 
Sound1.Parent = game.Workspace

local Sound2 = Instance.new("Sound")
Sound2.SoundId = "rbxassetid://11531641375" -- Tiếng kinh dị âm hưởng sâu (Dark Ambience)
Sound2.Volume = 5
Sound2.Parent = game.Workspace

-- Hàm kích hoạt
local function HùDọa()
    task.wait(5) -- Đợi 5 giây sau khi nó vào game cho nó mất cảnh giác
    
    Sound1:Play()
    Sound2:Play()
    ImageLabel.Visible = true
    TextLabel.Visible = true
    
    -- Hiệu ứng rung màn hình cực mạnh
    for i = 1, 20 do
        ImageLabel.Position = UDim2.new(-0.1, math.random(-20, 20), -0.1, math.random(-20, 20))
        task.wait(0.02)
    end
    
    -- Giữ ảnh thêm 2 giây rồi biến mất
    task.wait(2)
    ScreenGui:Destroy()
end

-- Bắt đầu
HùDọa()

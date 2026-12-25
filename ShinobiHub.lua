-- SHINOBI ORIGINS HUB - UI EDITION 1.0
-- Interface visual demonstrativa.
-- Os botoes apenas alternam o estado visual; nao executam automacoes no jogo.
-- Use em uma experiencia/projeto seu no Roblox Studio.

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("ShinobiOriginsHub")
if old then old:Destroy() end

local purple = Color3.fromRGB(164, 82, 255)
local dark = Color3.fromRGB(12, 9, 19)
local panel = Color3.fromRGB(26, 20, 37)
local white = Color3.fromRGB(245, 238, 255)
local muted = Color3.fromRGB(174, 157, 194)

local gui = Instance.new("ScreenGui")
gui.Name = "ShinobiOriginsHub"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(360, 410)
main.Position = UDim2.new(0.5, -180, 0.5, -205)
main.BackgroundColor3 = dark
main.BorderSizePixel = 0
main.ClipsDescendants = true
main.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 16)
corner.Parent = main

local outline = Instance.new("UIStroke")
outline.Color = purple
outline.Thickness = 1.6
outline.Transparency = 0.12
outline.Parent = main

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 76)
header.BackgroundColor3 = Color3.fromRGB(22, 15, 33)
header.BorderSizePixel = 0
header.Parent = main

local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Position = UDim2.fromOffset(18, 10)
title.Size = UDim2.new(1, -90, 0, 30)
title.Font = Enum.Font.GothamBold
title.Text = "SHINOBI  HUB"
title.TextColor3 = white
title.TextSize = 21
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local subtitle = Instance.new("TextLabel")
subtitle.BackgroundTransparency = 1
subtitle.Position = UDim2.fromOffset(19, 42)
subtitle.Size = UDim2.new(1, -100, 0, 18)
subtitle.Font = Enum.Font.GothamMedium
subtitle.Text = "ULTIMATE EDITION  •  UI 1.0"
subtitle.TextColor3 = purple
subtitle.TextSize = 10
subtitle.TextXAlignment = Enum.TextXAlignment.Left
subtitle.Parent = header

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(30, 30)
close.Position = UDim2.new(1, -43, 0, 15)
close.BackgroundColor3 = Color3.fromRGB(65, 35, 85)
close.Text = "×"
close.TextColor3 = white
close.TextSize = 22
close.Font = Enum.Font.GothamBold
close.AutoButtonColor = false
close.Parent = header
Instance.new("UICorner", close).CornerRadius = UDim.new(0, 8)

local content = Instance.new("Frame")
content.BackgroundTransparency = 1
content.Position = UDim2.fromOffset(16, 91)
content.Size = UDim2.new(1, -32, 1, -145)
content.Parent = main

local list = Instance.new("UIListLayout")
list.Padding = UDim.new(0, 9)
list.SortOrder = Enum.SortOrder.LayoutOrder
list.Parent = content

local states = {}

local function makeToggle(name, order)
    local button = Instance.new("TextButton")
    button.Name = name:gsub("%s", "") .. "Toggle"
    button.Size = UDim2.new(1, 0, 0, 46)
    button.BackgroundColor3 = panel
    button.Text = ""
    button.AutoButtonColor = false
    button.LayoutOrder = order
    button.Parent = content
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 10)

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(70, 52, 91)
    stroke.Transparency = 0.45
    stroke.Parent = button

    local label = Instance.new("TextLabel")
    label.BackgroundTransparency = 1
    label.Position = UDim2.fromOffset(13, 0)
    label.Size = UDim2.new(1, -105, 1, 0)
    label.Font = Enum.Font.GothamSemibold
    label.Text = name
    label.TextColor3 = white
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = button

    local status = Instance.new("TextLabel")
    status.Size = UDim2.fromOffset(62, 26)
    status.Position = UDim2.new(1, -75, 0.5, -13)
    status.BackgroundColor3 = Color3.fromRGB(67, 57, 78)
    status.Text = "OFF"
    status.TextColor3 = white
    status.TextSize = 11
    status.Font = Enum.Font.GothamBold
    status.Parent = button
    Instance.new("UICorner", status).CornerRadius = UDim.new(0, 7)

    states[name] = false

    button.Activated:Connect(function()
        states[name] = not states[name]
        local enabled = states[name]
        status.Text = enabled and "ON" or "OFF"

        TweenService:Create(status, TweenInfo.new(0.18), {
            BackgroundColor3 = enabled and purple or Color3.fromRGB(67, 57, 78)
        }):Play()

        TweenService:Create(stroke, TweenInfo.new(0.18), {
            Color = enabled and purple or Color3.fromRGB(70, 52, 91),
            Transparency = enabled and 0.05 or 0.45
        }):Play()
    end)
end

local features = {
    "Auto Farm",
    "Auto Roll",
    "Auto Quest",
    "ESP",
    "Auto Attack"
}

for index, feature in ipairs(features) do
    makeToggle(feature, index)
end

local footer = Instance.new("TextLabel")
footer.BackgroundTransparency = 1
footer.Position = UDim2.new(0, 16, 1, -37)
footer.Size = UDim2.new(1, -32, 0, 20)
footer.Font = Enum.Font.Gotham
footer.Text = "PURPLE NEON  •  VISUAL CONTROLS ONLY"
footer.TextColor3 = muted
footer.TextSize = 9
footer.Parent = main

-- Arrastar o painel pela barra superior
local dragging = false
local dragStart, startPosition

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale, startPosition.X.Offset + delta.X,
            startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

close.Activated:Connect(function()
    local tween = TweenService:Create(main, TweenInfo.new(0.22), {
        Size = UDim2.fromOffset(0, 0)
    })
    tween:Play()
    tween.Completed:Wait()
    gui:Destroy()
end)

-- Animacao de entrada
main.Size = UDim2.fromOffset(0, 0)
TweenService:Create(main, TweenInfo.new(0.55, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Size = UDim2.fromOffset(360, 410)
}):Play()

print("[SHINOBI HUB] Interface carregada. Controles visuais apenas.")

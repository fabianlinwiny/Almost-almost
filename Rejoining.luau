local TeleportService = game:GetService("TeleportService")
local Players = game:GetService("Players")
local VirtualUser = game:GetService("VirtualUser")

local player = Players.LocalPlayer
local waitTime = 40 * 60
local warnBefore = 5 * 60

local function rejoin()
    if not player or not player.Parent then
        return
    end
    pcall(function()
        TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, player)
    end)
end

player.Idled:Connect(function()
    VirtualUser:CaptureController()
    VirtualUser:ClickButton2(Vector2.new())
end)

local function notify(text)
    local gui = Instance.new("ScreenGui")
    gui.Name = "RejoinNotice"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 999
    gui.Parent = player:WaitForChild("PlayerGui")

    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0, 340, 0, 64)
    frame.Position = UDim2.new(0.5, -170, 1, -100)
    frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    frame.BackgroundTransparency = 0.25
    frame.BorderSizePixel = 0
    frame.Parent = gui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = frame

    local icon = Instance.new("ImageLabel")
    icon.Size = UDim2.new(0, 48, 0, 48)
    icon.Position = UDim2.new(0, 8, 0.5, -24)
    icon.BackgroundTransparency = 1
    icon.Image = "rbxassetid://6035047409"
    icon.Parent = frame

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -64, 1, 0)
    label.Position = UDim2.new(0, 64, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.Font = Enum.Font.GothamMedium
    label.TextSize = 18
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextWrapped = true
    label.Parent = frame

    task.delay(6, function()
        if gui and gui.Parent then
            gui:Destroy()
        end
    end)
end

print("[Auto-Rejoin] Active — rejoining every 40 minutes.")

while true do
    task.wait(waitTime - warnBefore)
    notify("Rejoining in 5 minutes.")
    task.wait(warnBefore)
    rejoin()
end

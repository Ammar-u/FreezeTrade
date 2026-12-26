-- Freeze Trade By Ammar
-- Client-side visual interface
-- No server-side trade or inventory modifications

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local BLUE = Color3.fromRGB(30, 120, 255)
local DARK = Color3.fromRGB(9, 15, 29)
local PANEL = Color3.fromRGB(17, 29, 49)
local WHITE = Color3.fromRGB(245, 248, 255)
local GREEN = Color3.fromRGB(50, 220, 135)

local function tween(obj, props, duration)
    local t = TweenService:Create(
        obj,
        TweenInfo.new(duration or 0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
        props
    )
    t:Play()
    return t
end

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = obj
end

local function stroke(obj, color, thickness)
    local s = Instance.new("UIStroke")
    s.Color = color
    s.Thickness = thickness or 1
    s.Parent = obj
    return s
end

local GUI = Instance.new("ScreenGui")
GUI.Name = "FreezeTradeByAmmar"
GUI.ResetOnSpawn = false
GUI.Parent = PlayerGui

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(410, 490)
Main.Position = UDim2.new(0.5, -205, 0.5, -245)
Main.BackgroundColor3 = DARK
Main.BorderSizePixel = 0
Main.Parent = GUI
corner(Main, 15)
stroke(Main, BLUE, 1.5)

local Gradient = Instance.new("UIGradient")
Gradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(19, 35, 63)),
    ColorSequenceKeypoint.new(1, DARK)
})
Gradient.Rotation = 90
Gradient.Parent = Main

-- Header
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 78)
Header.BackgroundColor3 = BLUE
Header.BorderSizePixel = 0
Header.Parent = Main
corner(Header, 15)

local HG = Instance.new("UIGradient")
HG.Color = ColorSequence.new(
    Color3.fromRGB(28, 115, 255),
    Color3.fromRGB(12, 48, 112)
)
HG.Parent = Header

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -55, 0, 35)
Title.Position = UDim2.fromOffset(18, 9)
Title.BackgroundTransparency = 1
Title.Text = "Freeze Trade By Ammar"
Title.TextColor3 = WHITE
Title.TextSize = 20
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local Subtitle = Instance.new("TextLabel")
Subtitle.Size = UDim2.new(1, -30, 0, 20)
Subtitle.Position = UDim2.fromOffset(19, 46)
Subtitle.BackgroundTransparency = 1
Subtitle.Text = "TRADE MANAGEMENT • CLIENT-SIDE VISUAL"
Subtitle.TextColor3 = Color3.fromRGB(205, 225, 255)
Subtitle.TextSize = 10
Subtitle.Font = Enum.Font.GothamMedium
Subtitle.TextXAlignment = Enum.TextXAlignment.Left
Subtitle.Parent = Header

local Close = Instance.new("TextButton")
Close.Size = UDim2.fromOffset(28, 28)
Close.Position = UDim2.new(1, -38, 0, 12)
Close.BackgroundColor3 = Color3.fromRGB(175, 50, 65)
Close.Text = "X"
Close.TextColor3 = WHITE
Close.Font = Enum.Font.GothamBold
Close.TextSize = 13
Close.Parent = Header
corner(Close, 20)

Close.MouseButton1Click:Connect(function()
    tween(Main, {
        Size = UDim2.fromOffset(0, 0)
    }, 0.25)
    task.wait(0.26)
    GUI:Destroy()
end)

-- Dragging
local dragging = false
local dragStart
local startPos

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- Notification
local Notice = Instance.new("TextLabel")
Notice.Size = UDim2.new(1, -30, 0, 35)
Notice.Position = UDim2.fromOffset(15, 85)
Notice.BackgroundColor3 = Color3.fromRGB(20, 75, 130)
Notice.TextColor3 = WHITE
Notice.Font = Enum.Font.GothamMedium
Notice.TextSize = 11
Notice.Visible = false
Notice.Parent = Main
corner(Notice, 8)

local noticeId = 0

local function notify(message)
    noticeId += 1
    local id = noticeId

    Notice.Text = message
    Notice.Visible = true
    Notice.BackgroundTransparency = 1
    Notice.TextTransparency = 1

    tween(Notice, {
        BackgroundTransparency = 0,
        TextTransparency = 0
    }, 0.2)

    task.delay(2.5, function()
        if id == noticeId and Notice.Parent then
            tween(Notice, {
                BackgroundTransparency = 1,
                TextTransparency = 1
            }, 0.25)
            task.wait(0.3)
            if id == noticeId then
                Notice.Visible = false
            end
        end
    end)
end

-- Username input
local Input = Instance.new("TextBox")
Input.Size = UDim2.new(1, -110, 0, 40)
Input.Position = UDim2.fromOffset(15, 132)
Input.BackgroundColor3 = PANEL
Input.PlaceholderText = "Enter player's username..."
Input.PlaceholderColor3 = Color3.fromRGB(140, 160, 190)
Input.Text = ""
Input.TextColor3 = WHITE
Input.Font = Enum.Font.Gotham
Input.TextSize = 13
Input.ClearTextOnFocus = false
Input.Parent = Main
corner(Input, 9)
stroke(Input, Color3.fromRGB(55, 105, 175))

local Select = Instance.new("TextButton")
Select.Size = UDim2.fromOffset(80, 40)
Select.Position = UDim2.new(1, -95, 0, 132)
Select.BackgroundColor3 = BLUE
Select.Text = "Select"
Select.TextColor3 = WHITE
Select.Font = Enum.Font.GothamBold
Select.TextSize = 13
Select.Parent = Main
corner(Select, 9)

-- Profile
local Profile = Instance.new("Frame")
Profile.Size = UDim2.new(1, -30, 0, 100)
Profile.Position = UDim2.fromOffset(15, 185)
Profile.BackgroundColor3 = PANEL
Profile.BorderSizePixel = 0
Profile.Parent = Main
corner(Profile, 12)
stroke(Profile, Color3.fromRGB(45, 85, 145))

local Avatar = Instance.new("ImageLabel")
Avatar.Size = UDim2.fromOffset(68, 68)
Avatar.Position = UDim2.fromOffset(14, 16)
Avatar.BackgroundColor3 = Color3.fromRGB(30, 50, 80)
Avatar.Parent = Profile
corner(Avatar, 50)
stroke(Avatar, BLUE, 2)

local Username = Instance.new("TextLabel")
Username.Size = UDim2.new(1, -120, 0, 28)
Username.Position = UDim2.fromOffset(94, 19)
Username.BackgroundTransparency = 1
Username.Text = "No Player Selected"
Username.TextColor3 = WHITE
Username.TextSize = 14
Username.Font = Enum.Font.GothamBold
Username.TextXAlignment = Enum.TextXAlignment.Left
Username.Parent = Profile

local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, -105, 0, 25)
Status.Position = UDim2.fromOffset(94, 47)
Status.BackgroundTransparency = 1
Status.Text = "Waiting for player..."
Status.TextColor3 = Color3.fromRGB(160, 180, 210)
Status.TextSize = 10
Status.Font = Enum.Font.Gotham
Status.TextXAlignment = Enum.TextXAlignment.Left
Status.Parent = Profile

local Connected = Instance.new("TextLabel")
Connected.Size = UDim2.fromOffset(75, 23)
Connected.Position = UDim2.new(1, -88, 0, 62)
Connected.BackgroundColor3 = Color3.fromRGB(20, 75, 53)
Connected.Text = "Connected"
Connected.TextColor3 = GREEN
Connected.Font = Enum.Font.GothamBold
Connected.TextSize = 9
Connected.Visible = false
Connected.Parent = Profile
corner(Connected, 20)

local selectedUsername

-- Select player
Select.MouseButton1Click:Connect(function()
    local username = Input.Text:match("^%s*(.-)%s*$")

    if username == "" then
        notify("Enter a username first!")
        return
    end

    Select.Text = "..."

    local target
    for _, p in ipairs(Players:GetPlayers()) do
        if p.Name:lower() == username:lower() then
            target = p
            break
        end
    end

    local userId

    if target then
        userId = target.UserId
    else
        local success, result = pcall(function()
            return Players:GetUserIdFromNameAsync(username)
        end)

        if success then
            userId = result
        end
    end

    if not userId then
        Select.Text = "Select"
        notify("Player not found!")
        return
    end

    selectedUsername = target and target.Name or username

    local success, image = pcall(function()
        return Players:GetUserThumbnailAsync(
            userId,
            Enum.ThumbnailType.HeadShot,
            Enum.ThumbnailSize.Size150x150
        )
    end)

    if success then
        Avatar.Image = image
    end

    Username.Text = selectedUsername
    Status.Text = "Player Add User = Selected " .. selectedUsername
    Connected.Visible = true

    Select.Text = "Select"

    notify("Successfully Selected User " .. selectedUsername)
end)

-- Action buttons
local function createButton(name, y)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -30, 0, 43)
    button.Position = UDim2.fromOffset(15, y)
    button.BackgroundColor3 = Color3.fromRGB(17, 77, 160)
    button.Text = name
    button.TextColor3 = WHITE
    button.Font = Enum.Font.GothamBold
    button.TextSize = 13
    button.AutoButtonColor = false
    button.Parent = Main
    corner(button, 10)
    stroke(button, Color3.fromRGB(65, 145, 255))

    local gradient = Instance.new("UIGradient")
    gradient.Color = ColorSequence.new(
        Color3.fromRGB(35, 125, 255),
        Color3.fromRGB(12, 55, 140)
    )
    gradient.Parent = button

    button.MouseEnter:Connect(function()
        tween(button, {
            BackgroundColor3 = Color3.fromRGB(35, 120, 230)
        }, 0.18)
    end)

    button.MouseLeave:Connect(function()
        tween(button, {
            BackgroundColor3 = Color3.fromRGB(17, 77, 160)
        }, 0.18)
    end)

    button.MouseButton1Down:Connect(function()
        tween(button, {
            Size = UDim2.new(1, -38, 0, 40)
        }, 0.08)
    end)

    button.MouseButton1Up:Connect(function()
        tween(button, {
            Size = UDim2.new(1, -30, 0, 43)
        }, 0.08)
    end)

    return button
end

-- Freeze Trade toggle
local Freeze = createButton("Freeze Trade: OFF", 302)
local frozen = false

Freeze.MouseButton1Click:Connect(function()
    frozen = not frozen

    Freeze.Text = frozen and "Freeze Trade: ON" or "Freeze Trade: OFF"

    notify(frozen and
        "Visual Freeze Enabled" or
        "Visual Freeze Disabled")
end)

-- Visual action processing
local function process(button, original, confirmation)
    if not selectedUsername then
        notify("Select a player first!")
        return
    end

    button.Active = false

    for i = 1, 3 do
        button.Text = "Processing" .. string.rep(".", i)
        task.wait(0.3)
    end

    button.Text = confirmation
    notify(confirmation .. " • VISUAL ONLY")

    task.wait(1.5)

    button.Text = original
    button.Active = true
end

local Accept = createButton("Force Accept", 355)

Accept.MouseButton1Click:Connect(function()
    process(Accept, "Force Accept", "Visual Accept Confirmed!")
end)

local Fruits = createButton("Force Add All Fruits", 408)

Fruits.MouseButton1Click:Connect(function()
    process(Fruits, "Force Add All Fruits", "Visual Fruits Added!")
end)

-- Footer
local Footer = Instance.new("TextLabel")
Footer.Size = UDim2.new(1, -30, 0, 18)
Footer.Position = UDim2.fromOffset(15, 465)
Footer.BackgroundTransparency = 1
Footer.Text = "AMMAR • TRADE INTERFACE"
Footer.TextColor3 = Color3.fromRGB(110, 140, 180)
Footer.Font = Enum.Font.GothamMedium
Footer.TextSize = 9
Footer.Parent = Main

-- Initial animation
Main.Size = UDim2.fromOffset(0, 0)
tween(Main, {
    Size = UDim2.fromOffset(410, 490)
}, 0.5)

print("Freeze Trade By Ammar loaded successfully.")

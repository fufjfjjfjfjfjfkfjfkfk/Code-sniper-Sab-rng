--[[
    CODE SNIPER V8 PREMIUM
    SAB RNG
    Admin: JumpScare
    Three-part collector
]]

local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local ADMIN = "JumpScare"
local GUI_NAME = "CodeSniperV8"

-- CONFIGURATION
local REQUIRED_PARTS = 3

-- REMOVE OLD GUI
pcall(function()
    CoreGui:FindFirstChild(GUI_NAME):Destroy()
end)

pcall(function()
    Player.PlayerGui:FindFirstChild(GUI_NAME):Destroy()
end)

-- GUI CREATION
local Gui = Instance.new("ScreenGui")
Gui.Name = GUI_NAME
Gui.ResetOnSpawn = false
Gui.Parent = CoreGui

if not Gui.Parent then
    Gui.Parent = Player:WaitForChild("PlayerGui")
end

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.fromOffset(370, 440)
Main.Position = UDim2.new(0.5, -185, 0.2, 0)
Main.BackgroundColor3 = Color3.fromRGB(19, 15, 32)
Main.BorderSizePixel = 0
Main.Parent = Gui

Instance.new("UICorner", Main).CornerRadius =
    UDim.new(0, 17)

local Border = Instance.new("UIStroke")
Border.Color = Color3.fromRGB(145, 85, 255)
Border.Thickness = 2
Border.Parent = Main

-- HEADER
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 65)
Header.BackgroundColor3 = Color3.fromRGB(40, 25, 65)
Header.BorderSizePixel = 0
Header.Parent = Main

Instance.new("UICorner", Header).CornerRadius =
    UDim.new(0, 17)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -70, 0, 30)
Title.Position = UDim2.fromOffset(16, 8)
Title.BackgroundTransparency = 1
Title.Text = "✦ CODE SNIPER V8"
Title.TextColor3 = Color3.fromRGB(255,255,255)
Title.TextSize = 21
Title.Font = Enum.Font.GothamBlack
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local Subtitle = Instance.new("TextLabel")
Subtitle.Size = UDim2.new(1, -70, 0, 18)
Subtitle.Position = UDim2.fromOffset(17, 38)
Subtitle.BackgroundTransparency = 1
Subtitle.Text = "PREMIUM ADMIN COLLECTOR"
Subtitle.TextColor3 = Color3.fromRGB(190,150,255)
Subtitle.TextSize = 10
Subtitle.Font = Enum.Font.GothamBold
Subtitle.TextXAlignment = Enum.TextXAlignment.Left
Subtitle.Parent = Header

-- MINIMIZE BUTTON
local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.fromOffset(35, 35)
Minimize.Position = UDim2.new(1, -47, 0, 14)
Minimize.Text = "—"
Minimize.TextSize = 20
Minimize.TextColor3 = Color3.new(1,1,1)
Minimize.BackgroundColor3 = Color3.fromRGB(90,55,140)
Minimize.Font = Enum.Font.GothamBold
Minimize.Parent = Header

Instance.new("UICorner", Minimize).CornerRadius =
    UDim.new(0, 8)

-- DRAG WINDOW
local dragging = false
local dragStart
local startPosition

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPosition = Main.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement
    ) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
    or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- STATUS
local function makeLabel(name, text, y, height, size)
    local obj = Instance.new("TextLabel")
    obj.Name = name
    obj.Position = UDim2.fromOffset(17, y)
    obj.Size = UDim2.new(1, -34, 0, height)
    obj.BackgroundTransparency = 1
    obj.Text = text
    obj.TextColor3 = Color3.fromRGB(240,235,255)
    obj.TextSize = size
    obj.Font = Enum.Font.GothamBold
    obj.TextXAlignment = Enum.TextXAlignment.Left
    obj.Parent = Main
    return obj
end

local Status = makeLabel(
    "Status",
    "● WAITING FOR JUMPSCARE",
    82, 25, 14
)

Status.TextColor3 = Color3.fromRGB(255,205,90)

local Admin = makeLabel(
    "Admin",
    "ADMIN FILTER: " .. ADMIN,
    112, 20, 12
)

local Count = makeLabel(
    "Count",
    "COLLECTED PARTS: 0 / 3",
    140, 22, 13
)

-- PROGRESS BAR
local BarBackground = Instance.new("Frame")
BarBackground.Position = UDim2.fromOffset(17, 170)
BarBackground.Size = UDim2.new(1, -34, 0, 9)
BarBackground.BackgroundColor3 = Color3.fromRGB(45,35,60)
BarBackground.Parent = Main

Instance.new("UICorner", BarBackground).CornerRadius =
    UDim.new(1,0)

local Bar = Instance.new("Frame")
Bar.Size = UDim2.new(0,0,1,0)
Bar.BackgroundColor3 = Color3.fromRGB(160,100,255)
Bar.Parent = BarBackground

Instance.new("UICorner", Bar).CornerRadius =
    UDim.new(1,0)

-- PART INDICATORS
local PartLabels = {}

for i = 1, REQUIRED_PARTS do
    local item = Instance.new("TextLabel")
    item.Size = UDim2.new(1/3, -8, 0, 30)
    item.Position = UDim2.new((i-1)/3, 5, 0, 192)
    item.BackgroundColor3 = Color3.fromRGB(42,32,58)
    item.Text = "PART " .. i .. ": WAITING"
    item.TextColor3 = Color3.fromRGB(170,160,190)
    item.TextSize = 10
    item.Font = Enum.Font.GothamBold
    item.Parent = Main

    Instance.new("UICorner", item).CornerRadius =
        UDim.new(0,7)

    PartLabels[i] = item
end

-- PREVIEW
local PreviewTitle = makeLabel(
    "PreviewTitle",
    "CODE PREVIEW",
    233, 20, 11
)

local Preview = Instance.new("TextBox")
Preview.Name = "Preview"
Preview.Position = UDim2.fromOffset(17, 257)
Preview.Size = UDim2.new(1, -34, 0, 105)
Preview.BackgroundColor3 = Color3.fromRGB(30,24,44)
Preview.TextColor3 = Color3.fromRGB(180,240,190)
Preview.TextSize = 12
Preview.Font = Enum.Font.Code
Preview.TextXAlignment = Enum.TextXAlignment.Left
Preview.TextYAlignment = Enum.TextYAlignment.Top
Preview.TextWrapped = true
Preview.MultiLine = true
Preview.ClearTextOnFocus = false
Preview.TextEditable = false
Preview.Text = "Waiting for code..."
Preview.Parent = Main

Instance.new("UICorner", Preview).CornerRadius =
    UDim.new(0,9)

-- BUTTONS
local function makeButton(name, text, x, width)
    local b = Instance.new("TextButton")
    b.Name = name
    b.Position = UDim2.fromOffset(x, 380)
    b.Size = UDim2.fromOffset(width, 38)
    b.BackgroundColor3 = Color3.fromRGB(100,60,165)
    b.Text = text
    b.TextColor3 = Color3.new(1,1,1)
    b.TextSize = 12
    b.Font = Enum.Font.GothamBold
    b.Parent = Main

    Instance.new("UICorner", b).CornerRadius =
        UDim.new(0,8)

    return b
end

local Start = makeButton("Start", "START", 17, 100)
local Stop = makeButton("Stop", "STOP", 135, 100)
local Reset = makeButton("Reset", "RESET", 253, 100)

-- COLLECTOR
local collecting = false
local parts = {}
local seen = {}

local function update()
    Count.Text = "COLLECTED PARTS: " ..
        #parts .. " / " .. REQUIRED_PARTS

    Bar.Size = UDim2.new(
        math.min(#parts / REQUIRED_PARTS, 1),
        0, 1, 0
    )

    for i = 1, REQUIRED_PARTS do
        if parts[i] then
            PartLabels[i].Text = "PART " .. i .. ": RECEIVED"
            PartLabels[i].TextColor3 =
                Color3.fromRGB(120,240,160)
            PartLabels[i].BackgroundColor3 =
                Color3.fromRGB(35,75,55)
        else
            PartLabels[i].Text = "PART " .. i .. ": WAITING"
            PartLabels[i].TextColor3 =
                Color3.fromRGB(170,160,190)
            PartLabels[i].BackgroundColor3 =
                Color3.fromRGB(42,32,58)
        end
    end

    Preview.Text = table.concat(parts, "")
end

local function reset()
    collecting = false
    parts = {}
    seen = {}

    Status.Text = "● WAITING FOR JUMPSCARE"
    Status.TextColor3 = Color3.fromRGB(255,205,90)

    update()
    Preview.Text = "Waiting for code..."
end

local function receive(message)
    local text = message.Text or ""
    if text == "" then return end

    local source = message.TextSource

    -- Only identifiable JumpScare messages are accepted.
    if not source then return end

    local sender = Players:GetPlayerByUserId(source.UserId)
    if not sender or sender.Name ~= ADMIN then return end

    -- Start a new transmission.
    local position = text:find("Code:", 1, true)

    if position then
        collecting = true
        parts = {}
        seen = {}

        Status.Text = "● COLLECTING"
        Status.TextColor3 = Color3.fromRGB(100,220,150)

        local first = text:sub(position + 5)
        first = first:gsub("^%s+", "")

        if first ~= "" then
            table.insert(parts, first)
        end

        update()
        return
    end

    if not collecting then return end
    if #parts >= REQUIRED_PARTS then return end

    if seen[text] then return end
    seen[text] = true

    table.insert(parts, text)
    update()

    if #parts == REQUIRED_PARTS then
        collecting = false

        Status.Text = "● COLLECTION COMPLETE"
        Status.TextColor3 = Color3.fromRGB(100,220,150)

        print("CODE SNIPER: Three parts collected.")
    end
end

local connection

local function connect()
    if connection then return end

    connection = TextChatService.MessageReceived:Connect(receive)
end

Start.MouseButton1Click:Connect(function()
    reset()
    collecting = true
    Status.Text = "● READY FOR CODE:"
    Status.TextColor3 = Color3.fromRGB(100,220,150)
    connect()
end)

Stop.MouseButton1Click:Connect(function()
    collecting = false
    Status.Text = "● COLLECTION PAUSED"
    Status.TextColor3 = Color3.fromRGB(255,190,90)
end)

Reset.MouseButton1Click:Connect(reset)

local minimized = false

Minimize.MouseButton1Click:Connect(function()
    minimized = not minimized

    for _, child in ipairs(Main:GetChildren()) do
        if child ~= Header and child ~= Border then
            child.Visible = not minimized
        end
    end

    Main.Size = minimized
        and UDim2.fromOffset(370,65)
        or UDim2.fromOffset(370,440)

    Minimize.Text = minimized and "+" or "—"
end)

connect()

print("CODE SNIPER V8 PREMIUM LOADED")

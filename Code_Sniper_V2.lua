-- CODE SNIPER V2 | Sol's RNG | Delta Mobile
-- Starts collecting ONLY after the configured admin sends "code".
-- Then collects the next 3 messages from that same admin in order.
-- Removes a leading "code:" from a part, but keeps words such as SCRIPT.
-- Shows/copies the result. It does not execute Lua or auto-redeem.

local Players = game:GetService("Players")
local TextChatService = game:GetService("TextChatService")

local ADMIN_NAME = "JumpScare" -- replace with the admin's Roblox username/display name
local REQUIRED_PARTS = 3
local RESET_AFTER = 18

local collecting = false
local parts = {}
local lastPartAt = 0
local finalCode = ""

local function cleanPart(s)
    s = tostring(s or ""):gsub("^%s+", ""):gsub("%s+$", "")
    -- Remove the marker only; preserve payload, including SCRIPT.
    s = s:gsub("^[Cc][Oo][Dd][Ee]%s*:%s*", "")
    return s:gsub("^%s+", ""):gsub("%s+$", "")
end

local gui = Instance.new("ScreenGui")
gui.Name = "CodeSniper"
gui.ResetOnSpawn = false
gui.Parent = game:GetService("CoreGui")

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(285, 185)
frame.Position = UDim2.new(0.5, -142, 0.65, -92)
frame.BackgroundColor3 = Color3.fromRGB(22, 19, 34)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = gui
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)
local outline = Instance.new("UIStroke", frame)
outline.Color = Color3.fromRGB(130, 80, 255)
outline.Thickness = 1.5

local function label(text, y, h, size, color)
    local obj = Instance.new("TextLabel")
    obj.BackgroundTransparency = 1
    obj.Position = UDim2.fromOffset(10, y)
    obj.Size = UDim2.new(1, -20, 0, h)
    obj.Font = Enum.Font.GothamBold
    obj.TextSize = size
    obj.TextColor3 = color
    obj.Text = text
    obj.Parent = frame
    return obj
end

label("CODE SNIPER V2", 8, 28, 18, Color3.fromRGB(225, 210, 255))
local status = label("WAITING FOR ADMIN: CODE", 38, 25, 11, Color3.fromRGB(180, 180, 195))

local codeBox = Instance.new("TextBox")
codeBox.Position = UDim2.fromOffset(10, 70)
codeBox.Size = UDim2.new(1, -20, 0, 38)
codeBox.BackgroundColor3 = Color3.fromRGB(39, 34, 54)
codeBox.TextColor3 = Color3.fromRGB(125, 255, 175)
codeBox.PlaceholderText = "Collected code appears here"
codeBox.PlaceholderColor3 = Color3.fromRGB(145, 140, 155)
codeBox.Text = ""
codeBox.ClearTextOnFocus = false
codeBox.Font = Enum.Font.Code
codeBox.TextSize = 14
codeBox.Parent = frame
Instance.new("UICorner", codeBox).CornerRadius = UDim.new(0, 7)

local function button(text, x, callback)
    local b = Instance.new("TextButton")
    b.Position = UDim2.new(x, 10, 0, 125)
    b.Size = UDim2.new(0.5, -15, 0, 35)
    b.BackgroundColor3 = Color3.fromRGB(100, 65, 205)
    b.TextColor3 = Color3.new(1, 1, 1)
    b.Text = text
    b.Font = Enum.Font.GothamBold
    b.TextSize = 12
    b.Parent = frame
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
    b.MouseButton1Click:Connect(callback)
end

local function resetCollection()
    collecting = false
    table.clear(parts)
    lastPartAt = 0
    status.Text = "WAITING FOR ADMIN: CODE"
    status.TextColor3 = Color3.fromRGB(180, 180, 195)
end

button("COPY CODE", 0, function()
    if finalCode == "" then
        status.Text = "NO COMPLETE CODE"
        return
    end
    if typeof(setclipboard) == "function" then
        setclipboard(finalCode)
        status.Text = "COPIED!"
    else
        codeBox:CaptureFocus()
        codeBox.CursorPosition = #codeBox.Text + 1
        status.Text = "SELECT TEXT TO COPY"
    end
end)

button("RESET", 0.5, function()
    finalCode = ""
    codeBox.Text = ""
    resetCollection()
end)

local function onMessage(message)
    local source = message.TextSource
    if not source then return end

    local sender = Players:GetPlayerByUserId(source.UserId)
    if not sender then return end

    local target = ADMIN_NAME:lower()
    if sender.Name:lower() ~= target and sender.DisplayName:lower() ~= target then
        return
    end

    local raw = tostring(message.Text or "")
    local trimmed = raw:lower():gsub("^%s+", ""):gsub("%s+$", "")

    -- Trigger: admin sends exactly "code" or "code:".
    if not collecting and (trimmed == "code" or trimmed == "code:") then
        collecting = true
        table.clear(parts)
        lastPartAt = os.clock()
        status.Text = "CODE SIGNAL FOUND - 0/3"
        status.TextColor3 = Color3.fromRGB(255, 205, 100)
        return
    end

    if not collecting then return end

    if os.clock() - lastPartAt > RESET_AFTER then
        resetCollection()
        return
    end

    local part = cleanPart(raw)
    if part == "" then return end

    table.insert(parts, part)
    lastPartAt = os.clock()
    status.Text = ("COLLECTING PART %d/%d"):format(#parts, REQUIRED_PARTS)
    status.TextColor3 = Color3.fromRGB(255, 205, 100)

    if #parts == REQUIRED_PARTS then
        finalCode = table.concat(parts, "")
        codeBox.Text = finalCode
        collecting = false
        table.clear(parts)
        lastPartAt = 0
        status.Text = "COMPLETE - COPY TO REDEEM"
        status.TextColor3 = Color3.fromRGB(125, 255, 175)
    end
end

local ok, err = pcall(function()
    TextChatService.MessageReceived:Connect(onMessage)
end)

if ok then
    print("[CODE SNIPER V2] Loaded; waiting for admin trigger: code")
else
    status.Text = "CHAT LISTENER ERROR"
    warn("[CODE SNIPER V2] " .. tostring(err))
end

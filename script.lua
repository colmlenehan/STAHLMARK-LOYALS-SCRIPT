-- Infinite Yield Lite (OFFLINE) + Stahlmark Key System (FINAL)
-- Put in StarterPlayerScripts

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")

local player = Players.LocalPlayer

-- ===== CHARACTER HELPERS =====
local function getChar() return player.Character or player.CharacterAdded:Wait() end
local function getRoot() return getChar():WaitForChild("HumanoidRootPart") end
local function getHum() return getChar():WaitForChild("Humanoid") end

-- ===== GUI =====
local gui = Instance.new("ScreenGui")
gui.Name = "InfiniteYieldLite"
gui.Parent = player:WaitForChild("PlayerGui")

-- ===== COMMAND BAR (HIDDEN UNTIL VALID KEY) =====
local frame = Instance.new("Frame")
frame.Size = UDim2.new(0,400,0,40)
frame.Position = UDim2.new(0.5,-200,1,-60)
frame.BackgroundColor3 = Color3.fromRGB(30,30,30)
frame.Visible = false
frame.Parent = gui

local box = Instance.new("TextBox")
box.Size = UDim2.new(1,0,1,0)
box.BackgroundTransparency = 1
box.TextColor3 = Color3.new(1,1,1)
box.PlaceholderText = "Command"
box.Text = ""
box.ClearTextOnFocus = false
box.Parent = frame

UIS.InputBegan:Connect(function(input, gpe)
	if gpe then return end
	if input.KeyCode == Enum.KeyCode.Semicolon and frame.Visible then
		box:CaptureFocus()
	end
end)

-- ===== KEY SYSTEM =====
local LOOTLABS_URL = "https://loot-link.com/s?tTYx5fma"
local API_URL = "https://key-generator.rxcreeper.workers.dev/validate?key="
local hasKey = false

local keyFrame = Instance.new("Frame")
keyFrame.Size = UDim2.new(0,300,0,160)
keyFrame.Position = UDim2.new(0.5,-150,0.5,-80)
keyFrame.BackgroundColor3 = Color3.fromRGB(15,15,30)
keyFrame.BorderSizePixel = 0
keyFrame.Parent = gui
Instance.new("UICorner", keyFrame).CornerRadius = UDim.new(0,12)

local keyBox = Instance.new("TextBox")
keyBox.Size = UDim2.new(1,-20,0,40)
keyBox.Position = UDim2.new(0,10,0,10)
keyBox.PlaceholderText = "Enter Key"
keyBox.Text = ""
keyBox.TextColor3 = Color3.new(1,1,1)
keyBox.BackgroundColor3 = Color3.fromRGB(25,25,50)
keyBox.BorderSizePixel = 0
keyBox.ClearTextOnFocus = false
keyBox.Parent = keyFrame
Instance.new("UICorner", keyBox).CornerRadius = UDim.new(0,8)

local infoLabel = Instance.new("TextLabel")
infoLabel.Size = UDim2.new(1,-20,0,20)
infoLabel.Position = UDim2.new(0,10,0,55)
infoLabel.BackgroundTransparency = 1
infoLabel.TextColor3 = Color3.fromRGB(180,180,255)
infoLabel.TextScaled = true
infoLabel.Text = "Click 'GET KEY' to start"
infoLabel.Parent = keyFrame

local getKeyBtn = Instance.new("TextButton")
getKeyBtn.Size = UDim2.new(0.5,-15,0,40)
getKeyBtn.Position = UDim2.new(0,10,0,80)
getKeyBtn.Text = "GET KEY"
getKeyBtn.BackgroundColor3 = Color3.fromRGB(31,39,80)
getKeyBtn.TextColor3 = Color3.new(1,1,1)
getKeyBtn.BorderSizePixel = 0
getKeyBtn.Parent = keyFrame
Instance.new("UICorner", getKeyBtn)

local copyBtn = Instance.new("TextButton")
copyBtn.Size = UDim2.new(0.5,-15,0,40)
copyBtn.Position = UDim2.new(0.5,5,0,80)
copyBtn.Text = "COPY"
copyBtn.BackgroundColor3 = Color3.fromRGB(31,39,80)
copyBtn.TextColor3 = Color3.new(1,1,1)
copyBtn.BorderSizePixel = 0
copyBtn.Parent = keyFrame
Instance.new("UICorner", copyBtn)

local verifyBtn = Instance.new("TextButton")
verifyBtn.Size = UDim2.new(1,-20,0,30)
verifyBtn.Position = UDim2.new(0,10,0,130)
verifyBtn.Text = "VERIFY"
verifyBtn.BackgroundColor3 = Color3.fromRGB(31,39,80)
verifyBtn.TextColor3 = Color3.new(1,1,1)
verifyBtn.BorderSizePixel = 0
verifyBtn.Parent = keyFrame
Instance.new("UICorner", verifyBtn)

local keyGenerated = false

-- GET KEY BUTTON
getKeyBtn.MouseButton1Click:Connect(function()
	keyGenerated = true
	keyBox.Text = LOOTLABS_URL
	infoLabel.Text = "Link copied / click COPY"
	if setclipboard then
		setclipboard(LOOTLABS_URL)
	end
end)

-- COPY BUTTON
copyBtn.MouseButton1Click:Connect(function()
	if keyGenerated then
		setclipboard(keyBox.Text)
		infoLabel.Text = "Copied!"
		task.wait(1.5)
		infoLabel.Text = "Click 'GET KEY' to start"
	end
end)

-- VERIFY BUTTON
verifyBtn.MouseButton1Click:Connect(function()
	local key = keyBox.Text
	if key == "" then
		verifyBtn.Text = "ENTER KEY"
		task.wait(1)
		verifyBtn.Text = "VERIFY"
		return
	end

	verifyBtn.Text = "CHECKING..."
	local success, response = pcall(function()
		return HttpService:GetAsync(API_URL .. key)
	end)

	if success then
		local data = HttpService:JSONDecode(response)
		if data.valid then
			hasKey = true
			keyFrame:Destroy()
			frame.Visible = true
			print("Access granted")
		else
			verifyBtn.Text = "INVALID"
			task.wait(1)
			verifyBtn.Text = "VERIFY"
		end
	else
		verifyBtn.Text = "ERROR"
		task.wait(1)
		verifyBtn.Text = "VERIFY"
	end
end)

-- ===== FEATURES =====
local noclip = false
RunService.Stepped:Connect(function()
	if noclip then
		for _,v in pairs(getChar():GetDescendants()) do
			if v:IsA("BasePart") then
				v.CanCollide = false
			end
		end
	end
end)

local xray = false
local function updateXray()
	for _,v in pairs(workspace:GetDescendants()) do
		if v:IsA("BasePart") and not v.Parent:FindFirstChildOfClass("Humanoid") then
			v.LocalTransparencyModifier = xray and 0.5 or 0
		end
	end
end

local danceTrack
local function dance()
	local hum = getHum()
	local anim = Instance.new("Animation")
	anim.AnimationId = "rbxassetid://507771019"
	danceTrack = hum:LoadAnimation(anim)
	danceTrack:Play()
end
local function undance() if danceTrack then danceTrack:Stop() end end

local flying = false
local bv, bg
local function fly()
	if flying then return end
	flying = true
	local root = getRoot()
	bv = Instance.new("BodyVelocity")
	bv.MaxForce = Vector3.new(9e9,9e9,9e9)
	bv.Parent = root
	bg = Instance.new("BodyGyro")
	bg.MaxTorque = Vector3.new(9e9,9e9,9e9)
	bg.Parent = root
	RunService.RenderStepped:Connect(function()
		if not flying then return end
		local cam = workspace.CurrentCamera
		local dir = Vector3.zero
		if UIS:IsKeyDown(Enum.KeyCode.W) then dir += cam.CFrame.LookVector end
		if UIS:IsKeyDown(Enum.KeyCode.S) then dir -= cam.CFrame.LookVector end
		if UIS:IsKeyDown(Enum.KeyCode.A) then dir -= cam.CFrame.RightVector end
		if UIS:IsKeyDown(Enum.KeyCode.D) then dir += cam.CFrame.RightVector end
		if UIS:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.new(0,1,0) end
		if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= Vector3.new(0,1,0) end
		bv.Velocity = dir.Magnitude > 0 and dir.Unit * 80 or Vector3.zero
		bg.CFrame = cam.CFrame
	end)
end
local function unfly() flying = false if bv then bv:Destroy() end if bg then bg:Destroy() end end

local function fling()
	local root = getRoot()
	local bav = Instance.new("BodyAngularVelocity")
	bav.MaxTorque = Vector3.new(9e9,9e9,9e9)
	bav.AngularVelocity = Vector3.new(0,1000,0)
	bav.Parent = root
	task.delay(2.5,function() bav:Destroy() end)
end

-- ===== COMMANDS =====
local cmds = {
	noclip = function() noclip = true end,
	clip = function() noclip = false end,
	xray = function() xray = true updateXray() end,
	unxray = function() xray = false updateXray() end,
	dance = dance,
	undance = undance,
	fly = fly,
	unfly = unfly,
	fling = fling
}

box.FocusLost:Connect(function(enter)
	if not enter then return end
	local cmd = box.Text:lower()
	box.Text = ""
	if not hasKey then
		print("Key required")
		return
	end
	if cmds[cmd] then cmds[cmd]() end
end)

print("Infinite Yield Lite + Stahlmark Key System Loaded")

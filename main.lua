local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local healOn = false

-- wait for MainGui
local mainGui = player.PlayerGui:WaitForChild("MainGui")

-- GUI
local sg = Instance.new("ScreenGui")
sg.Name = "HealTest"
sg.ResetOnSpawn = false
sg.Parent = player.PlayerGui

local btn = Instance.new("TextButton")
btn.Size = UDim2.new(0, 160, 0, 60)
btn.Position = UDim2.new(0.5, -80, 0.5, -30)
btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
btn.TextColor3 = Color3.fromRGB(255, 255, 255)
btn.Text = "Auto Heal: OFF"
btn.TextScaled = true
btn.Font = Enum.Font.GothamBold
btn.BorderSizePixel = 0
btn.Parent = sg
Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 12)

local hpLabel = Instance.new("TextLabel")
hpLabel.Size = UDim2.new(0, 160, 0, 30)
hpLabel.Position = UDim2.new(0.5, -80, 0.5, 40)
hpLabel.BackgroundTransparency = 1
hpLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
hpLabel.Text = "HP: ?"
hpLabel.TextScaled = true
hpLabel.Font = Enum.Font.Gotham
hpLabel.Parent = sg

local statusLabel = Instance.new("TextLabel")
statusLabel.Size = UDim2.new(0, 160, 0, 25)
statusLabel.Position = UDim2.new(0.5, -80, 0.5, 75)
statusLabel.BackgroundTransparency = 1
statusLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
statusLabel.Text = "idle"
statusLabel.TextScaled = true
statusLabel.Font = Enum.Font.Gotham
statusLabel.Parent = sg

-- update HP label
RunService.Heartbeat:Connect(function()
	local char = player.Character
	local hum = char and char:FindFirstChild("Humanoid")
	if hum then
		hpLabel.Text = "HP: "..math.floor(hum.Health).." / "..math.floor(hum.MaxHealth)
	end
end)

-- find and click bloodfruit button fresh each time
local function clickBloodfruit()
	local list = mainGui.RightPanel.Inventory.List -- fresh reference every call
	for _, frame in ipairs(list:GetChildren()) do
		if frame.Name == "Bloodfruit" then
			local imgBtn = frame:FindFirstChild("ImageButton")
			if imgBtn then
				imgBtn.InputBegan:Fire({
					UserInputType = Enum.UserInputType.Touch,
					KeyCode = Enum.KeyCode.Unknown,
					Delta = Vector3.zero,
					Position = Vector3.zero,
				}, false)
				return true
			end
		end
	end
	return false
end

-- toggle button
btn.MouseButton1Click:Connect(function()
	healOn = not healOn
	if healOn then
		btn.Text = "Auto Heal: ON"
		btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
		btn.TextColor3 = Color3.fromRGB(10, 10, 10)
		task.spawn(function()
			local hum = player.Character and player.Character:FindFirstChild("Humanoid")
			while healOn do
				if hum and hum.Health < hum.MaxHealth then
					local ok = clickBloodfruit()
					statusLabel.Text = ok and "healing..." or "no bloodfruit!"
				else
					statusLabel.Text = "hp full"
				end
				task.wait(1/41.9)
			end
		end)
	else
		healOn = false
		btn.Text = "Auto Heal: OFF"
		btn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
		btn.TextColor3 = Color3.fromRGB(255, 255, 255)
		statusLabel.Text = "idle"
	end
end)

print("HealTest loaded!")
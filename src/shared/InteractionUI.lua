-- This module creates the interaction UI
local InteractionUI = {}

function InteractionUI.create()
	local screenGui = Instance.new("ScreenGui")
	screenGui.Name = "InteractionUI"
	screenGui.ResetOnSpawn = false
	screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

	-- Main container frame (centered on screen)
	local container = Instance.new("Frame")
	container.Name = "Container"
	container.Size = UDim2.new(0, 200, 0, 200)
	container.Position = UDim2.new(0.5, -100, 0.5, -100)
	container.BackgroundTransparency = 1
	container.Visible = false
	container.Parent = screenGui

	-- Circle background (dark)
	local circleBackground = Instance.new("Frame")
	circleBackground.Name = "CircleBackground"
	circleBackground.Size = UDim2.new(0, 100, 0, 100)
	circleBackground.Position = UDim2.new(0.5, -50, 0.5, -50)
	circleBackground.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
	circleBackground.BackgroundTransparency = 0.3
	circleBackground.BorderSizePixel = 0
	circleBackground.Parent = container

	local bgCorner = Instance.new("UICorner")
	bgCorner.CornerRadius = UDim.new(1, 0)
	bgCorner.Parent = circleBackground

	-- Progress circle (will be animated)
	local progressCircle = Instance.new("ImageLabel")
	progressCircle.Name = "ProgressCircle"
	progressCircle.Size = UDim2.new(0, 90, 0, 90)
	progressCircle.Position = UDim2.new(0.5, -45, 0.5, -45)
	progressCircle.BackgroundTransparency = 1
	progressCircle.Image = "rbxassetid://3587367081"  -- Circle image
	progressCircle.ImageColor3 = Color3.fromRGB(100, 200, 255)
	progressCircle.ImageTransparency = 0.3
	progressCircle.Parent = container

	-- Progress fill (radial wipe)
	local progressFill = Instance.new("Frame")
	progressFill.Name = "ProgressFill"
	progressFill.Size = UDim2.new(0, 80, 0, 80)
	progressFill.Position = UDim2.new(0.5, -40, 0.5, -40)
	progressFill.BackgroundColor3 = Color3.fromRGB(100, 200, 255)
	progressFill.BackgroundTransparency = 0.5
	progressFill.BorderSizePixel = 0
	progressFill.ClipsDescendants = true
	progressFill.Parent = container

	local fillCorner = Instance.new("UICorner")
	fillCorner.CornerRadius = UDim.new(1, 0)
	fillCorner.Parent = progressFill

	-- Inner progress indicator
	local innerCircle = Instance.new("Frame")
	innerCircle.Name = "InnerCircle"
	innerCircle.Size = UDim2.new(1, 0, 1, 0)
	innerCircle.BackgroundColor3 = Color3.fromRGB(100, 200, 255)
	innerCircle.BorderSizePixel = 0
	innerCircle.Parent = progressFill

	local innerCorner = Instance.new("UICorner")
	innerCorner.CornerRadius = UDim.new(1, 0)
	innerCorner.Parent = innerCircle

	-- E key indicator
	local keyLabel = Instance.new("TextLabel")
	keyLabel.Name = "KeyLabel"
	keyLabel.Size = UDim2.new(0, 40, 0, 40)
	keyLabel.Position = UDim2.new(0.5, -20, 0.5, -20)
	keyLabel.BackgroundTransparency = 1
	keyLabel.Text = "E"
	keyLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	keyLabel.TextSize = 28
	keyLabel.Font = Enum.Font.GothamBold
	keyLabel.Parent = container

	-- Instruction text
	local instructionText = Instance.new("TextLabel")
	instructionText.Name = "InstructionText"
	instructionText.Size = UDim2.new(1, 0, 0, 30)
	instructionText.Position = UDim2.new(0, 0, 1, 10)
	instructionText.BackgroundTransparency = 1
	instructionText.Text = "Hold to Talk"
	instructionText.TextColor3 = Color3.fromRGB(255, 255, 255)
	instructionText.TextSize = 18
	instructionText.Font = Enum.Font.Gotham
	instructionText.TextStrokeTransparency = 0.5
	instructionText.Parent = container

	return screenGui
end

return InteractionUI

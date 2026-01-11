local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Load the UI module
local InteractionUI = require(ReplicatedStorage:WaitForChild("InteractionUI"))

-- Create the UI
local interactionGui = InteractionUI.create()
interactionGui.Parent = playerGui

local container = interactionGui.Container
local progressFill = container.ProgressFill
local innerCircle = progressFill.InnerCircle

-- Interaction settings
local INTERACTION_DISTANCE = 8
local HOLD_DURATION = 0.5

-- State variables
local currentNPC = nil
local isHoldingE = false
local holdStartTime = 0
local holdProgress = 0

-- Function to find nearby NPCs
local function findNearbyNPC()
	local character = player.Character
	if not character then return nil end

	local rootPart = character:FindFirstChild("HumanoidRootPart")
	if not rootPart then return nil end

	local playerPosition = rootPart.Position

	-- Look for NPCs in workspace
	for _, object in ipairs(workspace:GetChildren()) do
		if object:IsA("Model") and object.Name == "TalkingNPC" then
			local npcPart = object:FindFirstChild("Torso") or object.PrimaryPart
			if npcPart then
				local distance = (npcPart.Position - playerPosition).Magnitude
				if distance <= INTERACTION_DISTANCE then
					return object
				end
			end
		end
	end

	return nil
end

-- Function to update progress visual
local function updateProgressVisual(progress)
	-- Scale the inner circle based on progress (0 to 1)
	local scale = math.clamp(progress, 0, 1)
	innerCircle.Size = UDim2.new(scale, 0, scale, 0)
	innerCircle.Position = UDim2.new(0.5, -innerCircle.AbsoluteSize.X / 2, 0.5, -innerCircle.AbsoluteSize.Y / 2)
end

-- Function to show interaction UI
local function showInteractionUI()
	container.Visible = true
	updateProgressVisual(0)
end

-- Function to hide interaction UI
local function hideInteractionUI()
	container.Visible = false
	updateProgressVisual(0)
end

-- Function to handle successful interaction
local function onInteractionComplete(npc)
	print("Interacted with NPC:", npc.Name)

	-- Fire a RemoteEvent to tell server about interaction (we'll create this next)
	local interactEvent = ReplicatedStorage:FindFirstChild("NPCInteractEvent")
	if interactEvent then
		interactEvent:FireServer(npc)
	end

	-- Reset state
	isHoldingE = false
	holdProgress = 0
	updateProgressVisual(0)
end

-- Handle E key input
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end

	if input.KeyCode == Enum.KeyCode.E and currentNPC and not isHoldingE then
		isHoldingE = true
		holdStartTime = tick()
		holdProgress = 0
	end
end)

UserInputService.InputEnded:Connect(function(input, gameProcessed)
	if input.KeyCode == Enum.KeyCode.E then
		isHoldingE = false
		holdProgress = 0
		updateProgressVisual(0)
	end
end)

-- Main update loop
RunService.RenderStepped:Connect(function()
	-- Check for nearby NPCs
	local nearbyNPC = findNearbyNPC()

	if nearbyNPC ~= currentNPC then
		currentNPC = nearbyNPC

		if currentNPC then
			showInteractionUI()
		else
			hideInteractionUI()
			isHoldingE = false
			holdProgress = 0
		end
	end

	-- Update hold progress
	if isHoldingE and currentNPC then
		local currentTime = tick()
		local elapsed = currentTime - holdStartTime
		holdProgress = elapsed / HOLD_DURATION

		updateProgressVisual(holdProgress)

		-- Check if hold is complete
		if holdProgress >= 1 then
			onInteractionComplete(currentNPC)
		end
	end
end)

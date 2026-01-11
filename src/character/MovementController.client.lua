local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = game.Players.LocalPlayer
local character = script.Parent
local humanoid = character:WaitForChild("Humanoid")
local rootPart = character:WaitForChild("HumanoidRootPart")

-- Movement settings
local WALK_SPEED = 16
local SPRINT_SPEED = 32
local JUMP_POWER = 50

-- Movement state
local moveDirection = Vector3.new(0, 0, 0)
local isSprinting = false
local keysPressed = {
	W = false,
	A = false,
	S = false,
	D = false
}

-- Configure humanoid
humanoid.WalkSpeed = WALK_SPEED
humanoid.JumpPower = JUMP_POWER

-- Function to update movement direction
local function updateMoveDirection()
	local forward = 0
	local right = 0

	if keysPressed.W then forward = forward + 1 end
	if keysPressed.S then forward = forward - 1 end
	if keysPressed.D then right = right + 1 end
	if keysPressed.A then right = right - 1 end

	moveDirection = Vector3.new(right, 0, forward).Unit

	-- If no keys pressed, set to zero vector
	if forward == 0 and right == 0 then
		moveDirection = Vector3.new(0, 0, 0)
	end
end

-- Handle input
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end

	if input.KeyCode == Enum.KeyCode.W then
		keysPressed.W = true
		updateMoveDirection()
	elseif input.KeyCode == Enum.KeyCode.A then
		keysPressed.A = true
		updateMoveDirection()
	elseif input.KeyCode == Enum.KeyCode.S then
		keysPressed.S = true
		updateMoveDirection()
	elseif input.KeyCode == Enum.KeyCode.D then
		keysPressed.D = true
		updateMoveDirection()
	elseif input.KeyCode == Enum.KeyCode.LeftShift then
		isSprinting = true
		humanoid.WalkSpeed = SPRINT_SPEED
	elseif input.KeyCode == Enum.KeyCode.Space then
		if humanoid:GetState() ~= Enum.HumanoidStateType.Freefall then
			humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
		end
	end
end)

UserInputService.InputEnded:Connect(function(input, gameProcessed)
	if input.KeyCode == Enum.KeyCode.W then
		keysPressed.W = false
		updateMoveDirection()
	elseif input.KeyCode == Enum.KeyCode.A then
		keysPressed.A = false
		updateMoveDirection()
	elseif input.KeyCode == Enum.KeyCode.S then
		keysPressed.S = false
		updateMoveDirection()
	elseif input.KeyCode == Enum.KeyCode.D then
		keysPressed.D = false
		updateMoveDirection()
	elseif input.KeyCode == Enum.KeyCode.LeftShift then
		isSprinting = false
		humanoid.WalkSpeed = WALK_SPEED
	end
end)

-- Apply movement each frame
RunService.RenderStepped:Connect(function()
	if moveDirection.Magnitude > 0 then
		-- Get camera's look direction
		local camera = workspace.CurrentCamera
		local cameraCFrame = camera.CFrame

		-- Calculate movement relative to camera
		local cameraDirection = cameraCFrame.LookVector
		local cameraRight = cameraCFrame.RightVector

		-- Project camera direction onto horizontal plane
		cameraDirection = Vector3.new(cameraDirection.X, 0, cameraDirection.Z).Unit
		cameraRight = Vector3.new(cameraRight.X, 0, cameraRight.Z).Unit

		-- Calculate world space move direction
		local worldMoveDirection = (cameraDirection * moveDirection.Z + cameraRight * moveDirection.X)

		-- Move the character
		humanoid:Move(worldMoveDirection, false)
	end
end)

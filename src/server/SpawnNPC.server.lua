local ServerStorage = game:GetService("ServerStorage")

-- Create NPC Model
local npc = Instance.new("Model")
npc.Name = "TalkingNPC"

-- Create NPC parts
local torso = Instance.new("Part")
torso.Name = "Torso"
torso.Size = Vector3.new(2, 2, 1)
torso.Anchored = true
torso.BrickColor = BrickColor.new("Bright blue")
torso.Parent = npc

local head = Instance.new("Part")
head.Name = "Head"
head.Size = Vector3.new(2, 1, 1)
head.Anchored = true
head.BrickColor = BrickColor.new("Light orange")
head.Position = torso.Position + Vector3.new(0, 1.5, 0)
head.Parent = npc

-- Add a face
local face = Instance.new("Decal")
face.Name = "Face"
face.Face = Enum.NormalId.Front
face.Texture = "rbxasset://textures/face.png"
face.Parent = head

-- Create humanoid
local humanoid = Instance.new("Humanoid")
humanoid.Name = "Humanoid"
humanoid.Parent = npc

-- Set the primary part
npc.PrimaryPart = torso

-- Add interaction prompt
local proximityPrompt = Instance.new("ProximityPrompt")
proximityPrompt.Name = "TalkPrompt"
proximityPrompt.ActionText = "Talk"
proximityPrompt.ObjectText = "NPC"
proximityPrompt.MaxActivationDistance = 8
proximityPrompt.HoldDuration = 0.5
proximityPrompt.KeyboardKeyCode = Enum.KeyCode.E
proximityPrompt.Enabled = false  -- We'll handle this with custom UI
proximityPrompt.Parent = torso

-- Position NPC near spawn (adjust as needed)
npc:SetPrimaryPartCFrame(CFrame.new(0, 3, -10))

-- Parent to workspace
npc.Parent = workspace

print("NPC spawned at position:", npc.PrimaryPart.Position)

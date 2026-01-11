local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Create RemoteEvent for NPC interactions
local interactEvent = Instance.new("RemoteEvent")
interactEvent.Name = "NPCInteractEvent"
interactEvent.Parent = ReplicatedStorage

print("NPCInteractEvent created in ReplicatedStorage")

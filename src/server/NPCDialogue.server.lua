local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- Wait for the RemoteEvent (it's created by SetupRemoteEvents.server.lua)
local interactEvent = ReplicatedStorage:WaitForChild("NPCInteractEvent", 10)

if not interactEvent then
	warn("NPCInteractEvent not found in ReplicatedStorage!")
	return
end

print("NPCDialogue system initialized")

-- Dialogue options for the NPC
local dialogues = {
	"Hello there, traveler! Welcome to this world.",
	"The weather is lovely today, isn't it?",
	"Have you explored the area yet?",
	"I've been standing here for quite some time...",
	"It's nice to have someone to talk to!"
}

-- Keep track of dialogue index for each player
local playerDialogueIndex = {}

-- Handle interaction events
interactEvent.OnServerEvent:Connect(function(player, npc)
	-- Validate the NPC exists
	if not npc or not npc:IsDescendantOf(workspace) then
		return
	end

	-- Get or initialize dialogue index for this player
	if not playerDialogueIndex[player.UserId] then
		playerDialogueIndex[player.UserId] = 1
	end

	-- Get the current dialogue
	local dialogueIndex = playerDialogueIndex[player.UserId]
	local dialogue = dialogues[dialogueIndex]

	-- Send dialogue to player's chat
	local function sendMessage(msg)
		local StarterGui = game:GetService("StarterGui")
		-- Use ChatService to send message
		game:GetService("Chat"):Chat(npc.Head, msg, Enum.ChatColor.Blue)
	end

	sendMessage(dialogue)

	print(player.Name .. " interacted with NPC. Dialogue:", dialogue)

	-- Cycle to next dialogue
	playerDialogueIndex[player.UserId] = (dialogueIndex % #dialogues) + 1
end)

-- Clean up when player leaves
game.Players.PlayerRemoving:Connect(function(player)
	playerDialogueIndex[player.UserId] = nil
end)

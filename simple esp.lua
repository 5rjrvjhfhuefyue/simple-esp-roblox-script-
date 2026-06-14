local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local function applyHighlight(character)
	if not character then return end

	local old = character:FindFirstChild("ESP_Highlight")
	if old then
		old:Destroy()
	end

	local highlight = Instance.new("Highlight")
	highlight.Name = "ESP_Highlight"
	highlight.FillColor = Color3.fromRGB(0, 255, 0)
	highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
	highlight.FillTransparency = 0.5
	highlight.OutlineTransparency = 0
	highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop

	highlight.Adornee = character

	highlight.Parent = game:GetService("CoreGui") -- more stable than character
end

local function hookPlayer(player)
	if player == LocalPlayer then return end

	local function onChar(char)
		task.wait(0.1)
		applyHighlight(char)
	end

	player.CharacterAdded:Connect(onChar)

	if player.Character then
		onChar(player.Character)
	end
end

for _, p in ipairs(Players:GetPlayers()) do
	hookPlayer(p)
end

Players.PlayerAdded:Connect(hookPlayer)

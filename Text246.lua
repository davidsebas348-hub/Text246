-- AUTO ACTIVATE TOOLS
-- Cada 3 segundos
-- PC y MÓVIL

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local backpack = player:WaitForChild("Backpack")
local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")

-- CONFIG
local INTERVAL = 3
local DELAY_BETWEEN_TOOLS = 0.15

while task.wait(INTERVAL) do
	for _, tool in ipairs(backpack:GetChildren()) do
		if tool:IsA("Tool") then
			-- equipar
			humanoid:EquipTool(tool)
			task.wait(0.05)

			-- activar
			pcall(function()
				tool:Activate()
			end)

			task.wait(DELAY_BETWEEN_TOOLS)

			-- desequipar
			humanoid:UnequipTools()
		end
	end
end

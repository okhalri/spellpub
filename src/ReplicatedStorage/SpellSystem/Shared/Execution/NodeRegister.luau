--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local system = ReplicatedStorage.SpellSystem
local types = require(system.Types)

local nodeData = {
	funcs = {} :: {[string]: types.NodeFunction},
	data = {} :: {[string]: types.NodeData}
}

-- GetDescendants allows nodes to live in category subfolders (e.g. Nodes/Projectiles/Create Mana Bolt.luau).
for _, nodeModule in system.Shared.Nodes:GetDescendants() do
	if not nodeModule:IsA("ModuleScript") then
		continue
	end

	local name = nodeModule.Name
	local data: types.NodeDataWithFunction = (require)(nodeModule)

	nodeData.funcs[name] = data.Run
	nodeData.data[name] = data
end

return nodeData
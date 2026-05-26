--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local system = ReplicatedStorage.SpellSystem
local types = require(system.Types)

local nodeData = {
	funcs = {} :: {[string]: types.NodeFunction},
	data = {} :: {[string]: types.NodeData}
}

for i, nodeModule in system.Shared.Nodes:GetChildren() do
	print(nodeModule)
	local name = nodeModule.Name
	local data: types.NodeDataWithFunction = (require)(nodeModule)
	
	nodeData.funcs[name] = data.Run
	nodeData.data[name] = data
end

return nodeData
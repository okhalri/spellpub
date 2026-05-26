--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local system = ReplicatedStorage.SpellSystem
local types = require(system.Types)
local NT = require(system.Shared.NodeTypes)

local node = {} :: types.NodeDataWithFunction

node.NodeId           = "Print"
node.NodeColor        = Color3.new(0.2, 0.2, 0.2)
node.ImpactScene      = false
node.ShortDescription = "Prints a value to the output for debugging."
node.Description      = "Debug utility. Prints the incoming value with an optional label. The value is passed through unchanged."
node.NodeGroup        = "Computation"
node.ManaCost         = 0
node.Complexity       = 0

node.Components = {
	{ Position = 1, ComponentName = "Value",  Required = true,  Behavior = "Input",    TypeData = NT.GENERIC },
	{ Position = 2, ComponentName = "Label",  Required = false, Behavior = "Variable", TypeData = NT.STRING,  DefaultValue = "Print" },
	{ Position = 3, ComponentName = "Output", Required = false, Behavior = "Output",   TypeData = NT.GENERIC },
}

node.Run = function(context: types.Context, inputs: {[string]: types.DataPacket<any>}): ({[string]: types.DataPacket<any>}, number?)
	local value = inputs["Value"].Value
	local label = inputs["Label"] and tostring(inputs["Label"].Value) or "Print"

	print(`[{label}]:`, value)

	return {
		["Output"] = { Type = inputs["Value"].Type, Value = value }
	}
end

return node

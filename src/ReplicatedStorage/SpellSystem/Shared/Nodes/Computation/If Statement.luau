--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local system = ReplicatedStorage.SpellSystem
local types = require(system.Types)
local NT = require(system.Shared.NodeTypes)

-- Supported comparison operators; these are the valid values for the Comparison Type variable.
local COMPARATORS: {[string]: (any, any) -> boolean} = {
	["Equals"]             = function(a, b) return a == b end,
	["NotEquals"]          = function(a, b) return a ~= b end,
	["GreaterThan"]        = function(a, b) return (a :: number) > (b :: number) end,
	["LessThan"]           = function(a, b) return (a :: number) < (b :: number) end,
	["GreaterThanOrEqual"] = function(a, b) return (a :: number) >= (b :: number) end,
	["LessThanOrEqual"]    = function(a, b) return (a :: number) <= (b :: number) end,
}

local node = {} :: types.NodeDataWithFunction

node.NodeId           = "If Statement"
node.NodeColor        = Color3.new(0.294, 0.196, 0.392)
node.ImpactScene      = false
node.ShortDescription = "Gates further execution on a comparison between two values."
node.Description      = "Compares Input 1 and Input 2 using Comparison Type. If the condition is true, the Carried Value is passed through and execution continues. If false, the context is stopped — downstream nodes will not run. Two values of different runtime types always evaluate as false."
node.NodeGroup        = "Computation"
node.ManaCost         = 1
node.Complexity       = 4

node.Components = {
	{ Position = 1, ComponentName = "Input 1",        Required = true,  Behavior = "Input",    TypeData = NT.GENERIC_A },
	{ Position = 2, ComponentName = "Input 2",        Required = true,  Behavior = "Input",    TypeData = NT.GENERIC_A },
	{ Position = 3, ComponentName = "Comparison Type",Required = false, Behavior = "Variable", TypeData = NT.STRING,    DefaultValue = "Equals" },
	{ Position = 4, ComponentName = "Carried Value",  Required = true,  Behavior = "Input",    TypeData = NT.GENERIC_B },
	{ Position = 5, ComponentName = "Carried Value",  Required = false, Behavior = "Output",   TypeData = NT.GENERIC_B },
}

node.Run = function(context: types.Context, inputs: {[string]: types.DataPacket<any>}): ({[string]: types.DataPacket<any>}, number?)
	local val1           = inputs["Input 1"] and inputs["Input 1"].Value
	local val2           = inputs["Input 2"] and inputs["Input 2"].Value
	local comparisonType = inputs["Comparison Type"] and tostring(inputs["Comparison Type"].Value) or "Equals"
	local carried        = inputs["Carried Value"]

	if typeof(val1) ~= typeof(val2) then
		context:Stop()
		return {}
	end

	local comparator = COMPARATORS[comparisonType] or COMPARATORS["Equals"]
	local ok, passed = pcall(comparator, val1, val2)

	if not ok or not passed then
		context:Stop()
		return {}
	end

	return {
		["Carried Value"] = carried,
	}
end

return node

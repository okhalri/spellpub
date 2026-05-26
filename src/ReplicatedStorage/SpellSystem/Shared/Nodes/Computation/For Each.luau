--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local system = ReplicatedStorage.SpellSystem
local types = require(system.Types)
local NT = require(system.Shared.NodeTypes)

local node = {} :: types.NodeDataWithFunction

node.NodeId           = "For Each"
node.NodeColor        = Color3.new(0.294, 0.196, 0.392)
node.ImpactScene      = true
node.ShortDescription = "Iterates over each item in a set."
node.Description      = "Spawns SubSpell 1 once per element in Input Set, providing the current index and element as outputs to body nodes. Nodes connected to 'After' run after the full iteration. Loops cannot be nested."
node.NodeGroup        = "Computation"
node.ManaCost         = 1
node.Complexity       = 4

node.Components = {
	{ Position = 1, ComponentName = "Input Set",         Required = false, Behavior = "Input",  TypeData = NT.GENERIC_SET },
	{ Position = 2, ComponentName = "Current Iteration", Required = false, Behavior = "Output", TypeData = NT.NUMBER },
	{ Position = 3, ComponentName = "Object",            Required = false, Behavior = "Output", TypeData = NT.GENERIC },
	{ Position = 4, ComponentName = "After",             Required = false, Behavior = "Output", TypeData = NT.GENERIC },
}

node.Run = function(context: types.Context, inputs: {[string]: types.DataPacket<any>}): ({[string]: types.DataPacket<any>}, number?)
	local inputSet: {any} = (inputs["Input Set"] and inputs["Input Set"].Value) or {}
	local myNodeKey = context.Spell[context.CurrentStep]

	local lastIndex = 0
	for i, item in inputSet do
		lastIndex = i
		context.Outputs[myNodeKey] = {
			["Current Iteration"] = {Type = NT.NUMBER,  Value = i},
			["Object"]            = {Type = NT.GENERIC, Value = item},
			["After"]             = {Type = NT.GENERIC, Value = nil},
		}
		if #context.SubSpells > 0 then
			context:SpawnSubSpell(1)
		end
	end

	return {
		["Current Iteration"] = {Type = NT.NUMBER,  Value = lastIndex},
		["Object"]            = {Type = NT.GENERIC, Value = nil},
		["After"]             = {Type = NT.GENERIC, Value = nil},
	}
end

return node

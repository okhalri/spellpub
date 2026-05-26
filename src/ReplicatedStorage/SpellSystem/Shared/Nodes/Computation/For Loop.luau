--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local system = ReplicatedStorage.SpellSystem
local types = require(system.Types)
local NT = require(system.Shared.NodeTypes)
local validator = require(system.Shared.Execution.Validator)

local node = {} :: types.NodeDataWithFunction

node.NodeId           = "For Loop"
node.NodeColor        = Color3.new(0.294, 0.196, 0.392)
node.ImpactScene      = true
node.ShortDescription = "Repeats a set of nodes N times."
node.Description      = "Iterates from 1 to Loop Count, spawning SubSpell 1 on each pass with the current iteration index and input object available as outputs. Nodes connected to 'After' run once the loop completes. Note: loops cannot be nested."
node.NodeGroup        = "Computation"
node.ManaCost         = 1
node.Complexity       = 4

node.Components = {
	{ Position = 1, ComponentName = "Input Object",      Required = false, Behavior = "Input",    TypeData = NT.GENERIC },
	{ Position = 2, ComponentName = "Loop Count",        Required = false, Behavior = "Variable", TypeData = NT.NUMBER,  DefaultValue = "5" },
	{ Position = 3, ComponentName = "Current Iteration", Required = false, Behavior = "Output",   TypeData = NT.NUMBER },
	{ Position = 4, ComponentName = "Object",            Required = false, Behavior = "Output",   TypeData = NT.GENERIC },
	{ Position = 5, ComponentName = "After",             Required = false, Behavior = "Output",   TypeData = NT.GENERIC },
}

node.Run = function(context: types.Context, inputs: {[string]: types.DataPacket<any>}): ({[string]: types.DataPacket<any>}, number?)
	local loopCount: number = validator.Validate(NT.NUMBER, inputs["Loop Count"].Value) or 5
	local inputObject = inputs["Input Object"] and inputs["Input Object"].Value

	-- Pre-set this node's outputs before each subspell so body nodes can read them.
	-- SpawnSubSpell clones context.Outputs, so the clone sees the per-iteration values.
	local myNodeKey = context.Spell[context.CurrentStep]

	for i = 1, loopCount do
		context.Outputs[myNodeKey] = {
			["Current Iteration"] = {Type = NT.NUMBER,  Value = i},
			["Object"]            = {Type = NT.GENERIC, Value = inputObject},
			["After"]             = {Type = NT.GENERIC, Value = inputObject},
		}
		if #context.SubSpells > 0 then
			context:SpawnSubSpell(1)
		end
	end

	return {
		["Current Iteration"] = {Type = NT.NUMBER,  Value = loopCount},
		["Object"]            = {Type = NT.GENERIC, Value = inputObject},
		["After"]             = {Type = NT.GENERIC, Value = inputObject},
	}
end

return node

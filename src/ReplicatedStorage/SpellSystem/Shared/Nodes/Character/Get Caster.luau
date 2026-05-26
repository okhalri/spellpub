--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local system = ReplicatedStorage.SpellSystem
local types = require(system.Types)
local NT = require(system.Shared.NodeTypes)

local node = {} :: types.NodeDataWithFunction

node.NodeId           = "Get Caster"
node.NodeColor        = Color3.new(0.188235, 0.427451, 0.223529)
node.ImpactScene      = false
node.ShortDescription = "Returns the entity that cast this spell."
node.Description      = "Outputs context.Caster, the CasterExtension entity associated with whoever triggered this spell execution. Use as the Origin input for any node that needs the caster's position."
node.NodeGroup        = "Character"
node.ManaCost         = 0
node.Complexity       = 1

node.Components = {
	{ Position = 1, ComponentName = "Caster", Required = false, Behavior = "Output", TypeData = NT.ENTITY },
}

node.Run = function(context: types.Context, inputs: {[string]: types.DataPacket<any>}): ({[string]: types.DataPacket<any>}, number?)
	return {
		["Caster"] = {Type = NT.ENTITY, Value = context.Caster},
	}
end

return node

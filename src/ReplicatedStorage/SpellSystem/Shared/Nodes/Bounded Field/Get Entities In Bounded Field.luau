--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local system = ReplicatedStorage.SpellSystem
local types = require(system.Types)
local NT = require(system.Shared.NodeTypes)

local node = {} :: types.NodeDataWithFunction

node.NodeId           = "Get Entities In Bounded Field"
node.NodeColor        = Color3.new(0.266667, 0.431373, 0.490196)
node.ImpactScene      = false
node.ShortDescription = "Returns all entities currently inside a Bounded Field."
node.Description      = "Performs a spatial query against the EntityManager using the field's CFrame and Size, returning every registered entity whose model overlaps the region."
node.NodeGroup        = "Bounded Field"
node.ManaCost         = 1
node.Complexity       = 2

node.Components = {
	{ Position = 1, ComponentName = "Bounded Field", Required = true,  Behavior = "Input",  TypeData = NT.BOUNDED_FIELD },
	{ Position = 2, ComponentName = "Entities",      Required = false, Behavior = "Output", TypeData = NT.ENTITY_SET },
}

node.Run = function(context: types.Context, inputs: {[string]: types.DataPacket<any>}): ({[string]: types.DataPacket<any>}, number?)
	local bf: types.Entity<types.BoundedFieldExtension> = inputs["Bounded Field"].Value
	return {
		["Entities"] = {Type = NT.ENTITY_SET, Value = bf:GetTargets(context.EntityManager)},
	}
end

return node

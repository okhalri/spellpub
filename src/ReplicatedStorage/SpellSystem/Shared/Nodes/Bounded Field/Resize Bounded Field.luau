--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local system = ReplicatedStorage.SpellSystem
local types = require(system.Types)
local NT = require(system.Shared.NodeTypes)
local validator = require(system.Shared.Execution.Validator)

local node = {} :: types.NodeDataWithFunction

node.NodeId           = "Resize Bounded Field"
node.NodeColor        = Color3.new(0.266667, 0.431373, 0.490196)
node.ImpactScene      = true
node.ShortDescription = "Tweens a Bounded Field to a new size."
node.Description      = "Calls SetSize on the field, triggering a tween animation. The same field reference is passed through as output so it can chain into further nodes."
node.NodeGroup        = "Bounded Field"
node.ManaCost         = 1
node.Complexity       = 2

node.Components = {
	{ Position = 1, ComponentName = "Bounded Field", Required = true,  Behavior = "Input",    TypeData = NT.BOUNDED_FIELD },
	{ Position = 2, ComponentName = "Size",          Required = false, Behavior = "Variable", TypeData = NT.VECTOR3,       DefaultValue = "15, 15, 15" },
	{ Position = 3, ComponentName = "Bounded Field", Required = false, Behavior = "Output",   TypeData = NT.BOUNDED_FIELD },
}

node.Run = function(context: types.Context, inputs: {[string]: types.DataPacket<any>}): ({[string]: types.DataPacket<any>}, number?)
	local bf: types.Entity<types.BoundedFieldExtension> = inputs["Bounded Field"].Value
	local size: Vector3 = validator.Validate(NT.VECTOR3, inputs["Size"].Value) or Vector3.new(15, 15, 15)
	bf:SetSize(size)
	return {
		["Bounded Field"] = {Type = NT.BOUNDED_FIELD, Value = bf},
	}
end

return node

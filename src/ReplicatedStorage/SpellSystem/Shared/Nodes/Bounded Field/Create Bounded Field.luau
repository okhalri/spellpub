--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local system = ReplicatedStorage.SpellSystem
local types = require(system.Types)
local NT = require(system.Shared.NodeTypes)
local boundedFieldFactory = require(system.Shared.SpellObjects.BoundedField)
local validator = require(system.Shared.Execution.Validator)

local SHAPE_MAP: {[string]: Enum.PartType} = {
	Cube     = Enum.PartType.Block,
	Sphere   = Enum.PartType.Ball,
	Cylinder = Enum.PartType.Cylinder,
}

local node = {} :: types.NodeDataWithFunction

node.NodeId           = "Create Bounded Field"
node.NodeColor        = Color3.new(0.266667, 0.431373, 0.490196)
node.ImpactScene      = true
node.ShortDescription = "Creates a spatial bounding region anchored to an entity."
node.Description      = "Constructor node for Bounded Fields. Takes an Entity as its origin and an optional Size vector, and defines areas for targeting, detection, and spatial effects."
node.NodeGroup        = "Bounded Field"
node.ManaCost         = 1
node.Complexity       = 2

node.Components = {
	{ Position = 1, ComponentName = "Origin",       Required = true,  Behavior = "Input",    TypeData = NT.ENTITY },
	{ Position = 2, ComponentName = "Size",         Required = false, Behavior = "Variable", TypeData = NT.VECTOR3,       DefaultValue = "10, 10, 10" },
	{ Position = 3, ComponentName = "Follow Origin",Required = false, Behavior = "Variable", TypeData = NT.BOOLEAN,       DefaultValue = "False" },
	{ Position = 4, ComponentName = "Shape",        Required = false, Behavior = "Variable", TypeData = NT.STRING,        DefaultValue = "Cube" },
	{ Position = 5, ComponentName = "Bounded Field",Required = false, Behavior = "Output",   TypeData = NT.BOUNDED_FIELD },
}

node.Run = function(context: types.Context, inputs: {[string]: types.DataPacket<any>}): ({[string]: types.DataPacket<any>}, number?)
	local origin: types.Entity<types.AnyExtension> = inputs["Origin"].Value
	local size: Vector3   = validator.Validate(NT.VECTOR3,  inputs["Size"].Value)          or Vector3.new(10, 10, 10)
	local follow: boolean = validator.Validate(NT.BOOLEAN,  tostring(inputs["Follow Origin"].Value)) or false
	local shapeStr: string = tostring(inputs["Shape"].Value or "Cube")
	local shape: Enum.PartType = SHAPE_MAP[shapeStr] or Enum.PartType.Block

	local bf = boundedFieldFactory.new(origin.Owner, origin, size, shape, follow, context.World)
	context:RegisterEntity(bf :: types.Entity<types.AnyExtension>)

	return {
		["Bounded Field"] = {Type = NT.BOUNDED_FIELD, Value = bf},
	}
end

return node

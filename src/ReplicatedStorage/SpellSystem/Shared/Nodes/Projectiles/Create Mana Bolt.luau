--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local system = ReplicatedStorage.SpellSystem
local types = require(system.Types)
local NT = require(system.Shared.NodeTypes)
local projectileFactory = require(system.Shared.SpellObjects.Projectile)
local validator = require(system.Shared.Execution.Validator)

local node = {} :: types.NodeDataWithFunction

node.NodeId           = "Create Mana Bolt"
node.NodeColor        = Color3.new(0.490196, 0.282353, 0.309804)
node.ImpactScene      = true
node.ShortDescription = "Creates a homing mana projectile aimed at a target entity."
node.Description      = "Creates a mana projectile that targets an entity and can be modified by magic types and projectile behaviour nodes. Does not move until Launch Projectile is called."
node.NodeGroup        = "Projectiles"
node.ManaCost         = 2
node.Complexity       = 2

node.Components = {
	{ Position = 1, ComponentName = "Origin",    Required = true,  Behavior = "Input",    TypeData = NT.ENTITY },
	{ Position = 2, ComponentName = "Target",    Required = false, Behavior = "Input",    TypeData = NT.ENTITY },
	{ Position = 3, ComponentName = "Speed",     Required = false, Behavior = "Variable", TypeData = NT.NUMBER,     DefaultValue = "60" },
	{ Position = 4, ComponentName = "Lifetime",  Required = false, Behavior = "Variable", TypeData = NT.NUMBER,     DefaultValue = "5" },
	{ Position = 5, ComponentName = "Mana Bolt", Required = false, Behavior = "Output",   TypeData = NT.PROJECTILE },
}

node.Run = function(context: types.Context, inputs: {[string]: types.DataPacket<any>}): ({[string]: types.DataPacket<any>}, number?)
	local origin: types.Entity<types.AnyExtension>  = inputs["Origin"].Value
	local target: types.Entity<types.AnyExtension>? = inputs["Target"] and inputs["Target"].Value
	local speed: number    = validator.Validate(NT.NUMBER, inputs["Speed"].Value)   or 60
	local lifetime: number = validator.Validate(NT.NUMBER, inputs["Lifetime"].Value) or 5

	local bolt = projectileFactory.new(origin.Owner, origin, target, speed, lifetime, context.World, context.EntityManager)
	context:RegisterEntity(bolt :: types.Entity<types.AnyExtension>)

	return {
		["Mana Bolt"] = {Type = NT.PROJECTILE, Value = bolt},
	}
end

return node

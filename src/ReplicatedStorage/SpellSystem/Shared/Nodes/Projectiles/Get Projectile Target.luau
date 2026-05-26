--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local system = ReplicatedStorage.SpellSystem
local types = require(system.Types)
local NT = require(system.Shared.NodeTypes)

local node = {} :: types.NodeDataWithFunction

node.NodeId           = "Get Projectile Target"
node.NodeColor        = Color3.new(0.490196, 0.282353, 0.309804)
node.ImpactScene      = false
node.ShortDescription = "Returns the entity a projectile is currently aimed at."
node.Description      = "Outputs the current Target field of a projectile. Returns nil if the projectile has no target."
node.NodeGroup        = "Projectiles"
node.ManaCost         = 0
node.Complexity       = 1

node.Components = {
	{ Position = 1, ComponentName = "Projectile", Required = true,  Behavior = "Input",  TypeData = NT.PROJECTILE },
	{ Position = 2, ComponentName = "Target",     Required = false, Behavior = "Output", TypeData = NT.ENTITY },
}

node.Run = function(context: types.Context, inputs: {[string]: types.DataPacket<any>}): ({[string]: types.DataPacket<any>}, number?)
	local projectile: types.Entity<types.ProjectileExtension> = inputs["Projectile"].Value
	return {
		["Target"] = {Type = NT.ENTITY, Value = projectile.Target},
	}
end

return node

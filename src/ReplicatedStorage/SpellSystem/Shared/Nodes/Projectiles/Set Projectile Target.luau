--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local system = ReplicatedStorage.SpellSystem
local types = require(system.Types)
local NT = require(system.Shared.NodeTypes)

local node = {} :: types.NodeDataWithFunction

node.NodeId           = "Set Projectile Target"
node.NodeColor        = Color3.new(0.490196, 0.282353, 0.309804)
node.ImpactScene      = true
node.ShortDescription = "Changes the target a projectile homes toward."
node.Description      = "Calls SetTarget on the projectile, immediately redirecting its Direction toward the new entity. Useful for homing, chaining, or dynamic retargeting."
node.NodeGroup        = "Projectiles"
node.ManaCost         = 1
node.Complexity       = 2

node.Components = {
	{ Position = 1, ComponentName = "Projectile", Required = true,  Behavior = "Input",  TypeData = NT.PROJECTILE },
	{ Position = 2, ComponentName = "Target",     Required = true,  Behavior = "Input",  TypeData = NT.ENTITY },
	{ Position = 3, ComponentName = "Projectile", Required = false, Behavior = "Output", TypeData = NT.PROJECTILE },
}

node.Run = function(context: types.Context, inputs: {[string]: types.DataPacket<any>}): ({[string]: types.DataPacket<any>}, number?)
	local projectile: types.Entity<types.ProjectileExtension> = inputs["Projectile"].Value
	local target: types.Entity<types.AnyExtension>            = inputs["Target"].Value
	projectile:SetTarget(target)
	return {
		["Projectile"] = {Type = NT.PROJECTILE, Value = projectile},
	}
end

return node

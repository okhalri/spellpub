--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local system = ReplicatedStorage.SpellSystem
local types = require(system.Types)
local NT = require(system.Shared.NodeTypes)

local node = {} :: types.NodeDataWithFunction

node.NodeId           = "Launch Projectile"
node.NodeColor        = Color3.new(0.490196, 0.282353, 0.309804)
node.ImpactScene      = true
node.ShortDescription = "Begins moving a projectile."
node.Description      = "Transitions the projectile's State from Spawning to Flying so it starts moving each Heartbeat. Connect this after Create Mana Bolt and any configuration nodes."
node.NodeGroup        = "Projectiles"
node.ManaCost         = 1
node.Complexity       = 1

node.Components = {
	{ Position = 1, ComponentName = "Projectile", Required = true,  Behavior = "Input",  TypeData = NT.PROJECTILE },
	{ Position = 2, ComponentName = "Projectile", Required = false, Behavior = "Output", TypeData = NT.PROJECTILE },
}

node.Run = function(context: types.Context, inputs: {[string]: types.DataPacket<any>}): ({[string]: types.DataPacket<any>}, number?)
	local projectile: types.Entity<types.ProjectileExtension> = inputs["Projectile"].Value
	projectile:Launch()
	return {
		["Projectile"] = {Type = NT.PROJECTILE, Value = projectile},
	}
end

return node

--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local system = ReplicatedStorage.SpellSystem
local types = require(system.Types)
local NT = require(system.Shared.NodeTypes)

local node = {} :: types.NodeDataWithFunction

node.NodeId           = "Destroy Projectile"
node.NodeColor        = Color3.new(0.490196, 0.282353, 0.309804)
node.ImpactScene      = true
node.ShortDescription = "Immediately destroys a projectile."
node.Description      = "Calls Destroy on the projectile, removing its model and setting its State to Cancelled. Further Update calls on the entity are no-ops after this point."
node.NodeGroup        = "Projectiles"
node.ManaCost         = 0
node.Complexity       = 1

node.Components = {
	{ Position = 1, ComponentName = "Projectile", Required = true, Behavior = "Input", TypeData = NT.PROJECTILE },
}

node.Run = function(context: types.Context, inputs: {[string]: types.DataPacket<any>}): ({[string]: types.DataPacket<any>}, number?)
	local projectile: types.Entity<types.ProjectileExtension> = inputs["Projectile"].Value
	projectile:Destroy()
	return {}
end

return node

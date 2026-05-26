--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local system = ReplicatedStorage.SpellSystem
local types = require(system.Types)
local NT = require(system.Shared.NodeTypes)

local node = {} :: types.NodeDataWithFunction

node.NodeId           = "On Projectile Hit"
node.NodeColor        = Color3.new(0.490196, 0.282353, 0.309804)
node.ImpactScene      = false
node.ShortDescription = "Yields spell execution until a projectile hits something."
node.Description      = "Registers an OnHit callback on the projectile and suspends the spell's coroutine. Execution resumes once the projectile collides, outputting the struck entity and world position. A timeout equal to the remaining lifetime prevents the spell from hanging forever."
node.NodeGroup        = "Projectiles"
node.ManaCost         = 0
node.Complexity       = 3

node.Components = {
	{
		Position      = 1,
		ComponentName = "Projectile",
		Required      = true,
		Behavior      = "Input",
		TypeData      = NT.PROJECTILE,
	},
	{
		Position      = 2,
		ComponentName = "Hit Entity",
		Required      = false,
		Behavior      = "Output",
		TypeData      = NT.ENTITY,
	},
	{
		Position      = 3,
		ComponentName = "Hit Position",
		Required      = false,
		Behavior      = "Output",
		TypeData      = NT.VECTOR3,
	},
}

node.Run = function(context: types.Context, inputs: {[string]: types.DataPacket<any>}): ({[string]: types.DataPacket<any>}, number?)
	local projectile: types.Entity<types.ProjectileExtension> = inputs["Projectile"].Value

	local hitEvent = Instance.new("BindableEvent")
	local hitEntityResult: types.Entity<types.AnyExtension>? = nil
	local hitPositionResult: Vector3 = Vector3.zero

	-- Guard prevents the timeout and the real hit from both resolving the event.
	local fired = false

	local index = #projectile.OnHitBindings + 1
	projectile.OnHitBindings[index] = function(hitEntity: types.Entity<types.AnyExtension>?, hitPos: Vector3)
		if fired then return end
		fired = true
		projectile.OnHitBindings[index] = nil :: any  -- self-remove to prevent unbounded growth
		hitEntityResult   = hitEntity
		hitPositionResult = hitPos
		hitEvent:Fire()
	end

	local remaining = projectile.Lifetime - (os.clock() - projectile.SpawnTime)
	if remaining > 0 then
		task.delay(remaining, function()
			if fired then return end
			fired = true
			hitEvent:Fire()
		end)
	end

	-- Yield this coroutine; Heartbeat continues EntityManager.Update() in the background.
	hitEvent.Event:Wait()
	hitEvent:Destroy()

	return {
		["Hit Entity"]   = {Type = NT.ENTITY,  Value = hitEntityResult},
		["Hit Position"] = {Type = NT.VECTOR3, Value = hitPositionResult},
	}
end

return node

--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local system = ReplicatedStorage.SpellSystem
local types = require(system.Types)
local entityConstructor = require(system.Shared.SpellObjects.Entity)

-- Closed-over string constants avoid stringly-typed State comparisons across methods.
local State = {
	Spawning  = "Spawning",
	Flying    = "Flying",
	PostHit   = "PostHit",
	Cancelled = "Cancelled",
}

local function createProjectilePart(world: WorldRoot, position: Vector3, lookTarget: Vector3): BasePart
	local part = Instance.new("Part")
	part.Size = Vector3.new(0.3, 0.3, 1.2)
	part.Anchored = true
	part.CanCollide = false
	part.CastShadow = false
	part.Material = Enum.Material.Neon
	part.Color = Color3.fromRGB(180, 100, 255)
	part.CFrame = CFrame.new(position, lookTarget)
	part.Parent = world
	return part
end

return {
	new = function(
		owner: Player,
		origin: types.Entity<types.AnyExtension>,
		target: types.Entity<types.AnyExtension>?,
		speed: number,
		lifetime: number,
		world: WorldRoot,
		entityManager: types.EntityManager
	): types.Entity<types.ProjectileExtension>
		local startPos = origin.Coordinate.Position
		local targetPos = target and target.Coordinate.Position or startPos + Vector3.new(0, 0, -10)
		local initialDir = CFrame.new(startPos, targetPos).LookVector

		local model = createProjectilePart(world, startPos, targetPos)

		-- Per-projectile params exclude the projectile's own part to prevent self-intersection.
		local raycastParams = RaycastParams.new()
		raycastParams.FilterDescendantsInstances = {model}
		raycastParams.FilterType = Enum.RaycastFilterType.Exclude

		local entity = entityConstructor.new(owner, CFrame.new(startPos, targetPos)) :: types.Entity<types.ProjectileExtension>
		entity.Extensions = {"Projectile"}
		entity._Model = model
		entity.Target = target
		entity.SeekStrength = 10
		entity.Speed = speed
		entity.State = State.Spawning
		entity.Direction = initialDir
		entity.Lifetime = lifetime
		entity.SpawnTime = os.clock()
		entity.OnHitBindings = {}

		model:SetAttribute("EntityId", entity.Id)

		function entity:Update(dt: number)
			if self.State ~= State.Flying then return end

			if os.clock() - self.SpawnTime >= self.Lifetime then
				self.State = State.Cancelled
				return
			end

			if self.Target then
				local toTarget = self.Target.Coordinate.Position - self.Coordinate.Position
				if toTarget.Magnitude > 0.5 then
					self.Direction = self.Direction:Lerp(toTarget.Unit, self.SeekStrength * dt)
				end
			end

			local step = self.Direction * self.Speed * dt

			-- Update Coordinate first so _Model.CFrame reflects the new position this frame.
			self.Coordinate = CFrame.new(self.Coordinate.Position + step)
			self._Model.CFrame = CFrame.new(self.Coordinate.Position, self.Coordinate.Position + self.Direction)

			local ray = world:Raycast(self.Coordinate.Position - step, step, raycastParams)
			if not ray then return end

			self.State = State.PostHit

			local hitEntity: types.Entity<types.AnyExtension>? = nil
			local parent = ray.Instance.Parent
			if parent and parent:IsA("Model") then
				local id: string? = parent:GetAttribute("EntityId")
				if id then
					hitEntity = entityManager:GetById(id) :: types.Entity<types.AnyExtension>?
				end
			end

			for _, binding in self.OnHitBindings do
				binding(hitEntity, ray.Position)
			end
		end

		function entity:CleanUp()
			if self._Model.Parent then
				self._Model:Destroy()
			end
		end

		function entity:Launch()
			self.State = State.Flying
		end

		function entity:SetTarget(newTarget: types.Entity<types.AnyExtension>)
			self.Target = newTarget
			local toTarget = newTarget.Coordinate.Position - self.Coordinate.Position
			if toTarget.Magnitude > 0 then
				self.Direction = toTarget.Unit
			end
		end

		function entity:Destroy()
			self.State = State.Cancelled
			self:CleanUp()
		end

		return entity
	end,
}

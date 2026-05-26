--!strict
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local system = ReplicatedStorage.SpellSystem
local types = require(system.Types)
local entityConstructor = require(system.Shared.SpellObjects.Entity)

local TWEEN_INFO = TweenInfo.new(0.5)

local function buildCornerEdgeTweens(parent: BasePart, targetCF: CFrame, targetSize: Vector3): {Tween}
	local container = parent:FindFirstChild("CornerEdgeParts") :: Folder
	if not container then
		container = Instance.new("Folder")
		container.Name = "CornerEdgeParts"
		container.Parent = parent
	end

	local startCF = parent.CFrame
	local startSize = parent.Size

	local right = targetCF.RightVector
	local up = targetCF.UpVector
	local look = targetCF.LookVector

	local tweens = {}

	for x = -1, 1, 2 do
		for y = -1, 1, 2 do
			for z = -1, 1, 2 do
				local startCornerWorld = startCF * CFrame.new(
					startSize.X * 0.5 * x,
					startSize.Y * 0.5 * y,
					startSize.Z * 0.5 * z
				)
				local goalCornerWorld = targetCF * CFrame.new(
					targetSize.X * 0.5 * x,
					targetSize.Y * 0.5 * y,
					targetSize.Z * 0.5 * z
				)

				local edgeDirs = {
					-right * x,
					-up * y,
					look * z,
				}

				for w, dir in edgeDirs do
					local edgeName = `{x}/{y}/{z}/{w}`
					local edgePart = container:FindFirstChild(edgeName) :: Part

					if not edgePart then
						edgePart = Instance.new("Part")
						edgePart.Name = edgeName
						edgePart.Anchored = true
						edgePart.CanCollide = false
						edgePart.Material = Enum.Material.Neon
						edgePart.Color = Color3.fromRGB(255, 255, 255)
						edgePart.Size = Vector3.new(0.1, 0.1, 1)
						local startCenter = startCornerWorld.Position + dir * 0.5
						edgePart.CFrame = CFrame.lookAt(startCenter, startCenter + dir)
						edgePart.Parent = container
					end

					local goalCenter = goalCornerWorld.Position + dir * 0.5
					local goalCFrame = CFrame.lookAt(goalCenter, goalCenter + dir)
					table.insert(tweens, TweenService:Create(edgePart, TWEEN_INFO, {
						CFrame = goalCFrame,
						Size = Vector3.new(0.1, 0.1, 1),
					}))
				end
			end
		end
	end

	return tweens
end

return {
	new = function(
		owner: Player,
		origin: types.Entity<types.AnyExtension>,
		size: Vector3,
		shape: Enum.PartType,
		followOrigin: boolean,
		world: WorldRoot
	): types.Entity<types.BoundedFieldExtension>
		local originCF = origin.Coordinate
		print(origin)
		local part = Instance.new("Part")
		part.Anchored = true
		part.CanCollide = false
		part.Size = Vector3.zero
		part.CFrame = originCF
		part.Shape = shape
		part.Material = Enum.Material.Neon
		part.Color = Color3.new(0.333333, 0.666667, 1)
		part.Transparency = 0.8
		part.Parent = world

		local entity = entityConstructor.new(owner, originCF) :: types.Entity<types.BoundedFieldExtension>
		entity.Extensions = {"BoundedField"}
		entity._Part = part
		entity.Size = size
		entity.Shape = shape
		entity.FollowOrigin = followOrigin
		entity.Rules = {}

		part:SetAttribute("EntityId", entity.Id)

		-- Track active tweens so SetSize can cancel them before starting new ones.
		local activeTweens: {Tween} = {}

		local function applyTweens(newTweens: {Tween})
			for _, t in activeTweens do t:Cancel() end
			activeTweens = newTweens
			for _, t in newTweens do t:Play() end
		end

		applyTweens(buildCornerEdgeTweens(part, originCF, size))
		TweenService:Create(part, TWEEN_INFO, {Size = size}):Play()

		function entity:Update(_dt: number)
			if not self.FollowOrigin then return end
			local newCF = origin.Coordinate
			if self.Coordinate == newCF then return end
			self.Coordinate = newCF
			self._Part.CFrame = newCF
		end

		function entity:CleanUp()
			for _, t in activeTweens do t:Cancel() end
			self._Part:Destroy()
		end

		function entity:SetSize(newSize: Vector3)
			self.Size = newSize
			local newTweens = buildCornerEdgeTweens(self._Part, self.Coordinate, newSize)
			table.insert(newTweens, TweenService:Create(self._Part, TWEEN_INFO, {Size = newSize}))
			task.defer(function() applyTweens(newTweens) end)
		end

		function entity:GetTargets(entityManager: types.EntityManager): {types.Entity<types.AnyExtension>}
			return entityManager:GetInBounds(self.Coordinate, self.Size)
		end

		return entity
	end,
}

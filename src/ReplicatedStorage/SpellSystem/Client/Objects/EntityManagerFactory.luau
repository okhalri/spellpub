--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local system = ReplicatedStorage.SpellSystem
local types = require(system.Types)

local mt = {}
mt.__index = mt

local function getEntitiesFromQueryResult(self: types.EntityManager, result: {BasePart}): {types.Entity<types.AnyExtension>}
	local hits: {[Model]: boolean} = {}
	
	local entities = {}
	for _, part in result do
		if not part.Parent or not part.Parent:IsA("Model") or hits[part.Parent] then
			continue
		end
		
		hits[part.Parent] = true
		local id: string? = part.Parent:GetAttribute("EntityId")
		local entity = id and self:GetById(id)
		
		if entity then
			table.insert(entities, entity)
		end
	end
	print(hits)
	print(entities)
	return entities
end

function mt.Register(self: types.EntityManager, entity: types.Entity<types.AnyExtension>)
	self.EntityById[entity.Id] = entity
end

function mt.Unregister(self: types.EntityManager, entity: types.Entity<types.AnyExtension>)
	self.EntityById[entity.Id] = nil
	
	if entity.CleanUp :: any then
		entity:CleanUp()
	end
end

function mt.Destroy(self: types.EntityManager)
	self._UpdateConnection:Disconnect()
	table.clear(self.EntityById)
end

function mt.GetById(self: types.EntityManager, id: string): types.Entity<types.AnyExtension>?
	return self.EntityById[id]
end

function mt.GetInRange(self: types.EntityManager, origin: Vector3, range: number): { types.Entity<types.AnyExtension> }
	return getEntitiesFromQueryResult(self, self.World:GetPartBoundsInRadius(origin, range))
end

function mt.GetInBounds(self: types.EntityManager, cFrame: CFrame, size: Vector3): { types.Entity<types.AnyExtension> }
	return getEntitiesFromQueryResult(self, self.World:GetPartBoundsInBox(cFrame, size))
end

function mt.Filter(self: types.EntityManager, predicate: (types.Entity<types.AnyExtension>) -> boolean): { types.Entity<types.AnyExtension> }
	local passed = {}
	
	for i, entity in self.EntityById do
		if predicate(entity) then
			table.insert(passed, entity)
		end
	end
	
	return passed
end

function mt.GetWithExtension<T>(self: types.EntityManager, extensionKey: string): { types.Entity<T> }
	local passed = {}

	for i, entity in self.EntityById do
		if table.find(entity.Extensions, extensionKey) then
			table.insert(passed, entity)
		end
	end

	return passed
end

function mt.GetOwnedBy(self: types.EntityManager, owner: Player): { types.Entity<types.AnyExtension> }
	local passed = {}

	for i, entity in self.EntityById do
		if entity.Owner == owner then
			table.insert(passed, entity)
		end
	end

	return passed
end

function mt.Update(self: types.EntityManager, dt: number)
	for i, entity in self.EntityById do
		if entity.Update :: any then
			entity:Update(dt) 
		end
	end
end

function mt.new(world: WorldRoot?): types.EntityManager
	local self = setmetatable({
		EntityById = {},
		World = world or workspace
	} :: any, mt) :: types.EntityManager
	
	self._UpdateConnection = RunService.Heartbeat:Connect(function(dt: number)
		self:Update(dt)
	end)
	
	return self	
end

return mt
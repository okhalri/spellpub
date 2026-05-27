--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local system = ReplicatedStorage.SpellSystem
local types = require(system.Types)

local entityConstructor = require(system.Shared.SpellObjects.Entity)

local mt = {}
mt.__index = mt

function mt.new(owner: Player, coordinate: CFrame, character: Model): types.Entity<types.CharacterExtension>
	local entity = entityConstructor.new(owner, coordinate) :: types.Entity<types.CharacterExtension>
	
	entity.Character = character
	character:SetAttribute("EntityId", entity.Id)
	return entity
end

return mt
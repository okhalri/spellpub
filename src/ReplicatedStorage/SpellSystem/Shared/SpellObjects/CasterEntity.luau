--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local system = ReplicatedStorage.SpellSystem
local types = require(system.Types)

local characterEntityConstructor = require(system.Shared.SpellObjects.CharacterEntity)

local mt = {}
mt.__index = mt

function mt.new(owner: Player, coordinate: CFrame, character: Model, castingSpeed: number, mana: number): types.Entity<types.CasterExtension>
	local entity = characterEntityConstructor.new(owner, coordinate, character) :: types.Entity<types.CasterExtension>
	
	entity.CastingSpeed = castingSpeed
	entity.Mana = mana
	
	return entity
end

return mt
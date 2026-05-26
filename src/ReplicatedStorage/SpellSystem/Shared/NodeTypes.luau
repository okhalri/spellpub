--!strict
-- Shared TypeData constants for node Component definitions.
-- Import this in every node file instead of re-declaring these inline.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local types = require(ReplicatedStorage.SpellSystem.Types)

local NodeTypes: {[string]: types.TypeData} = {
	ENTITY       = {Kind = "Concrete", Set = false, Type = "Entity"},
	ENTITY_SET   = {Kind = "Concrete", Set = true,  Type = "Entity"},
	NUMBER       = {Kind = "Concrete", Set = false, Type = "Number"},
	VECTOR3      = {Kind = "Concrete", Set = false, Type = "Vector3"},
	BOOLEAN      = {Kind = "Concrete", Set = false, Type = "Boolean"},
	STRING       = {Kind = "Concrete", Set = false, Type = "String"},
	BOUNDED_FIELD = {Kind = "Concrete", Set = false, Type = "BoundedField"},
	PROJECTILE   = {Kind = "Concrete", Set = false, Type = "Projectile"},
	GENERIC      = {Kind = "Generic",  Set = false, GenericName = "T"},
	GENERIC_SET  = {Kind = "Generic",  Set = true,  GenericName = "T"},
	GENERIC_A    = {Kind = "Generic",  Set = false, GenericName = "A"},
	GENERIC_B    = {Kind = "Generic",  Set = false, GenericName = "B"},
}

return NodeTypes

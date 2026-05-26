--!strict
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer :: Player

local system = ReplicatedStorage.SpellSystem
local objects = system.Client.Objects

local types = require(system.Types)

local sceneFactory = require(objects.SceneFactory)

local entityManagerFactory = require(objects.EntityManagerFactory)
local contextFactory = require(objects.ContextFactory)
local compiler = require(system.Client.Core.Compiler)
local casterEntityFactory = require(system.Shared.SpellObjects.CasterEntity)

local scene = sceneFactory.new()

scene.Signals.Run:connect(function() 
	local nodes = {}

	for i, v in scene.NodesById do
		table.insert(nodes, v)
	end

	local entityManager = entityManagerFactory.new()
	local caster = casterEntityFactory.new(player, CFrame.new(), player.Character :: Model, 1, 200)
	local compiledSpell = compiler.Compile(nodes, scene.Connections)
	local context = contextFactory.new(entityManager, caster, compiledSpell)	
	
	print(compiledSpell)
	print(context)	
	context:Next()
end)

return nil
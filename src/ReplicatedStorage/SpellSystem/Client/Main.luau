--!strict
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer :: Player

require(script.Parent.BuildAssets)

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

	local worldModel = scene.UiObjects.Viewport:FindFirstChild("WorldModel") :: WorldModel
	local character = worldModel:FindFirstChild("Caster") :: Model
	local humanoidRootPart = character:FindFirstChild("HumanoidRootPart") :: BasePart

	local entityManager = entityManagerFactory.new()
	
	local enemyFolder = worldModel:FindFirstChild("Enemies") :: Folder
	for i, v in enemyFolder:GetChildren() do
		if v:IsA("Model") then
			local enemyHumanoidRootPart = v:FindFirstChild("HumanoidRootPart") :: BasePart
			if enemyHumanoidRootPart then
				local enemyEntity = casterEntityFactory.new(player, enemyHumanoidRootPart.CFrame, v, 1, 200)
				entityManager:Register(enemyEntity)
			end
		end
	end
	local caster = casterEntityFactory.new(player, humanoidRootPart.CFrame, character, 1, 200)
	entityManager:Register(caster)
	
	local compiledSpell = compiler.Compile(nodes, scene.Connections)
	local context = contextFactory.new(entityManager, caster, compiledSpell, worldModel)	
	print(compiledSpell)
	print(context)	
	context:Run()
	context:CleanUp()
	entityManager:Destroy()
end)

return nil
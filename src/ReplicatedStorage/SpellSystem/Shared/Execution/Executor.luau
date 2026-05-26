--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local system = ReplicatedStorage.SpellSystem
local types = require(system.Types)

local activeContexts: {[string]: types.Context} = {}

local executor = {}

function executor.Run(context: types.Context)
	activeContexts[context.SpellId] = context
	
	context.State = "Running"
	local success, err = pcall(context.Next, context)
	if not success then
		print(err)
	end
	
	context:Stop()
	context:CleanUp()
end

return executor
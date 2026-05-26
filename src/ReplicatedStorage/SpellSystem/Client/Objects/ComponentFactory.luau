--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local system = ReplicatedStorage.SpellSystem
local types = require(system.Types)

local assets = system.Client.Assets
local portTyping = require(system.Client.Core.PortTyping)

local factory = {}

local function MakeComponentFrame(data: types.ComponentData, parent: types.NodeFrame): types.ComponentFrame
	local frame: types.ComponentFrame
	
	if data.Behavior == "Input" then
		frame = assets.Input:Clone() :: any
		portTyping.SetType(frame.TextLabel.Input, data.TypeData)
	elseif data.Behavior == "Output" then
		frame = assets.Output:Clone() :: any
		portTyping.SetType(frame.TextLabel.Output, data.TypeData)
	else
		frame = assets.Variable:Clone() :: any
		frame.TextBox.PlaceholderText = `{portTyping.GetTypeString(data.TypeData)}: {data.DefaultValue}`
	end
	
	frame.Parent = parent.Container
	frame.TextLabel.Text = data.ComponentName
	frame.LayoutOrder = data.Position
	frame.BackgroundColor3 = data.Position % 2 ~= 1 and Color3.new(0.223529, 0.223529, 0.223529) or Color3.new(0.262745, 0.262745, 0.262745)
	
	return frame
end

function factory.new(data: types.ComponentData, node: types.Node): types.Component
	local component: types.Component = {
		Frame = MakeComponentFrame(data, node.Frame),
		ComponentName = data.ComponentName,
		Behavior = data.Behavior,
		Type = table.clone(data.TypeData),
		Parent = node,
		
		CurrentValue = data.DefaultValue,
		DefaultValue = data.DefaultValue,
		
		GenericId = data.GenericId,
		Required = data.Required,
	}
	
	return component
end

return factory
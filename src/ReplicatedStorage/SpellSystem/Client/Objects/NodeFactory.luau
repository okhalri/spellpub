--!strict
local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local system = ReplicatedStorage.SpellSystem
local types = require(system.Types)

local assets = system.Client.Assets
local componentFactory = require(system.Client.Objects.ComponentFactory)

local factory = {}

local function MakeNodeFrame(nodeData: types.NodeData, node: types.Node)
	local frame = assets.Node:Clone()
	
	frame.Container.TitleCard.BackgroundColor3 = nodeData.NodeColor
	frame.Container.TitleCard.TextLabel.Text = nodeData.NodeId
	
	node.Frame = frame :: any
	
	for _, componentData in nodeData.Components do
		table.insert(node.Components, componentFactory.new(componentData, node))
	end	
end

function factory.new(data: types.NodeData): types.Node
	local node: types.Node = {
		NodeId = data.NodeId,
		Frame = nil :: any,
		Position = Vector2.new(),
		Components = {},
		Generics = {},
		ImpactScene = true,
		UniqueId = HttpService:GenerateGUID()
	}
	
	MakeNodeFrame(data, node)
	
	return node 
end

return factory
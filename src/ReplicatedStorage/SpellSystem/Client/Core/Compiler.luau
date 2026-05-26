--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local system = ReplicatedStorage.SpellSystem
local types = require(system.Types)

local validation = require(system.Shared.Execution.Validator)

local compiler = {}

function compiler.Serialize(nodes: {types.Node}, connections: {types.Connection}): types.SavableSpell
	local savableNodes: {types.SavableNode} = {}
	local savableConnections: {types.SavableConnection} = {}
	
	local map: {[types.Node]: number} = {}
	
	for i, node in nodes do
		local savable: types.SavableNode = {
			Id = node.NodeId,
			Position = {
				X = node.Position.X,
				Y = node.Position.Y
			},
			Variables = {},
		}
		
		for _, component in node.Components do
			if component.Behavior == "Variable" then
				savable.Variables[component.ComponentName] = component.CurrentValue
			end
		end
		
		table.insert(savableNodes, savable)
		
		map[node] = i
	end
	
	for _, connection in connections do
		table.insert(savableConnections, {
			From = map[connection.From.Node],
			To = map[connection.To.Node],
			FromPort = connection.From.Component.ComponentName,
			ToPort = connection.To.Component.ComponentName	
		})
	end
	
	return {
		Nodes = savableNodes,
		Connections = savableConnections
	}
end

local function CompileNodes(nodes: {types.Node}, connections: {types.Connection}): {types.CompiledNode}	
	local nodeMap: {[types.Node]: number} = {}
	
	for i, node in nodes do
		nodeMap[node] = i
	end
	
	local compiledNodes: {types.CompiledNode} = {}
	
	for i, dataNode in nodes do
		local node: types.CompiledNode = {
			Id = dataNode.NodeId,
			Requires = {},
			Variables = {}
		}
		
		for _, component in dataNode.Components do
			if component.Behavior == "Input" then
				local connection = component.BoundConnection
				if not connection then
					assert(component.Required, `node {dataNode.NodeId} failed to compile because component: {component}`)
					
					table.insert(node.Requires, {
						Filled = false,
						InputName = component.ComponentName,
						FallbackValue = {
							Type = component.Type,
							Value = component.DefaultValue
						}
					} :: types.NodeRequire)
				else
					table.insert(node.Requires, {
						From = nodeMap[connection.From.Node],
						Filled = true,
						OutputName = connection.From.Component.ComponentName,
						InputName = component.ComponentName
					} :: types.NodeRequire)
				end
				
				continue
			end
			
			if component.Behavior == "Variable" then
				local value = component.CurrentValue or component.DefaultValue
				
				assert(validation.IsValueOfType(component.Type, value), `node {dataNode.NodeId} failed to compile because value: {value} can not be converted to type: {component.Type}`)
				
				table.insert(node.Variables, {
					Name = component.ComponentName,
					Value = {
						Type = component.Type,
						Value = value
					}
				})
			end
		end
		
		compiledNodes[i] = node
	end
	
	return compiledNodes
end

local function collect(context: types.MapContext, index: number, group: {number}): {number}?
	if context.Visited[index] then
		return nil
	end

	context.Visited[index] = true
	table.insert(group, index)
	
	local connection = context.Connections[index]
	
	
	for neighbor in connection.From do
		collect(context, neighbor, group)
	end
	
	for neighbor in connection.To do
		collect(context, neighbor, group)
	end

	return group
end

local function topoSort(context: types.TopoSortContext, index: number)
	assert(not context.Storage[index], "Loop detected at ".. index)
	if context.Visited[index] then
		return
	end
	
	context.Storage[index] = true
	
	for dependency in context.Connections[index].From do
		topoSort(context, dependency)
	end
	
	context.Storage[index] = false
	context.Visited[index] = true
	table.insert(context.Result, index)
end

local function MakeOrGetConnection(context: types.MapContext, index: number): types.MapConnection
	local connection = context.Connections[index]
	
	if not connection then
		connection = {
			To = {},
			From = {}
		}
		context.Connections[index] = connection
	end
	
	return connection
end

local function MapSpell(compiledNodes: {types.CompiledNode}): ({number}, {{number}})
	local spells: {{number}} = {}
	local context: types.MapContext = {
		Visited = {},
		Connections = {}
	}
	
	for index, compiledNode in compiledNodes do
		local primaryConnection = MakeOrGetConnection(context, index)
		
		for _, requiredData in compiledNode.Requires do
			if requiredData.Filled then
				if requiredData.ControlFlow then
					continue
				end
				
				local secondaryConnection = MakeOrGetConnection(context, requiredData.From)
				
				primaryConnection.From[requiredData.From] = true
				secondaryConnection.To[index] = true
			end
		end
	end
	
	for index in compiledNodes do
		local grouping = collect(context, index, {})
		
		if grouping then
			table.insert(spells, grouping)
		end
	end
	
	local largest, largestSize = 1, 0
	for index, spell in spells do
		if #spell > largestSize then
			largest = index
			largestSize = #spell
		end
		
		local topoContex: types.TopoSortContext = {
			Visited = {},
			Storage = {},
			Connections = context.Connections,
			Result = {}
		}
		
		for _, nodeId in spell do
			topoSort(topoContex, nodeId)
		end
		
		spells[index] = topoContex.Result
	end
	
	local mainSpell = table.remove(spells, largest) :: {number}
	
	return mainSpell, spells
end

function compiler.Compile(nodes: {types.Node}, connections: {types.Connection}): types.CompiledSpell	
	print("Compile Start")
	local now = os.clock()
	local compiledNodes: {types.CompiledNode} = CompileNodes(nodes, connections)
	local spell: {number}, subSpells: {{number}} = MapSpell(compiledNodes)
	print("Compile stop\n Total Time Taken: ".. os.clock()-now)
	return {
		Nodes = compiledNodes,
		Spell = spell,
		SubSpells = subSpells
	}
end

return compiler
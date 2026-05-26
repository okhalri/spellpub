--!strict
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local system = ReplicatedStorage.SpellSystem
local assets = system.Client.Assets
local types = require(system.Types)

local signal = require(ReplicatedStorage.Dependencies.Signal)

local compiler = require(system.Client.Core.Compiler)
local validator = require(system.Shared.Execution.Validator)
local register = require(system.Shared.Execution.NodeRegister)
local nodeFactory = require(system.Client.Objects.NodeFactory)
local connectionFactory = require(system.Client.Objects.ConnectionFactory)
local portTyping = require(system.Client.Core.PortTyping)

local player = Players.LocalPlayer :: Player
local camera = workspace.CurrentCamera :: Camera

local uiTween = TweenInfo.new(.25)

local weakMt = {__mode = "v"}

local function weakReference<T>(a: T & any): T
	return setmetatable(a, weakMt)
end

local function GetDragPosition(initialMousePos: Vector2, initialNodePos: Vector2, currentMousePos: Vector2): Vector2
	return currentMousePos - initialMousePos + initialNodePos
end

local function SnapToGrid(position: Vector2, gridSize: number): Vector2
	return Vector2.new(position.X // gridSize * gridSize, position.Y // gridSize * gridSize)
end

local function GetFinalPosition(initialMousePos: Vector2, initialNodePos: Vector2, currentMousePos: Vector2, gridSize: number): Vector2
	local goal = GetDragPosition(initialMousePos, initialNodePos, currentMousePos) + Vector2.new(gridSize, gridSize) / 2
	return SnapToGrid(goal, gridSize)
end

local function SetNodePosition(self: types.Scene, node: types.Node, position: Vector2, tween: boolean?)
	if position == node.Position then
		return
	end
	
	node.Position = position
	
	if tween then
		TweenService:Create(node.Frame, uiTween, {Position = UDim2.fromOffset(position.X, position.Y)}):Play()
	else
		node.Frame.Position = UDim2.fromOffset(position.X, position.Y)
	end
	
	self:UpdateConnectionsBoundToNode(node)
	self.HasUnsavedChanges = true
end

local function GetAllConnectionsBoundToNode(node: types.Node): {types.Connection}
	local t = {}

	for i, component in node.Components do
		if component.BoundConnection then
			table.insert(t, component.BoundConnection)
		end
	end

	return t
end

local function GetTypeFromCompnent(component: types.Component): types.TypeData
	if component.Type.Kind ~= "Generic" then
		return component.Type
	end

	local genericType = component.Parent.Generics[component.Type.GenericName]

	if not genericType then
		return component.Type
	end

	return {
		Kind = "Concrete",
		Type = genericType,
		Set = component.Type.Set
	}
end

local function RemoveConnection(self: types.Scene, connection: types.Connection)
	local connectionIndex = table.find(self.Connections, connection)
	if connectionIndex then
		table.remove(self.Connections, connectionIndex)
	end

	connection.To.Component.BoundConnection = nil
	connection.From.Component.BoundConnection = nil
	connection.Path2D:Destroy()
end

local function SerializeNode(node: types.Node): types.SerializedNode
	local serializedNode: types.SerializedNode = {
		UniqueId = node.UniqueId,
		Position = node.Position,
		NodeId = node.NodeId,
		Values = {},
		GenericTypes = {},
		Connections = {}
	}

	for i, component in node.Components do
		if component.BoundConnection then
			local connection = component.BoundConnection

			table.insert(serializedNode.Connections, {
				To = {
					Node = connection.To.Node.UniqueId,
					Component = connection.To.Component.ComponentName
				},
				From = {
					Node = connection.From.Node.UniqueId,
					Component = connection.From.Component.ComponentName
				}
			})
		elseif component.Behavior == "Variable" and component.CurrentValue then
			serializedNode.Values[component.ComponentName] = component.CurrentValue
		end
	end

	for generic, value in node.Generics do
		serializedNode.GenericTypes[generic] = value
	end

	return serializedNode
end

local function CreateConnection(self: types.Scene, from: types.Component, to: types.Component): types.Connection
	local connection = connectionFactory.new(from, to, self.UiObjects.Container)
	table.insert(self.Connections, connection)
	return connection
end

local function isPointInRegion(point: Vector2, c1: Vector2, c2: Vector2)
	return point.X > c1.X and point.X < c2.X and point.Y > c1.Y and point.Y < c2.Y
end

local function CreateNode(self: types.Scene, nodeId: string, customuid: string?): types.Node
	local nodeData = register.data[nodeId]
	local node = nodeFactory.new(nodeData)

	if customuid then
		node.UniqueId = customuid
	end


	node.Frame.Parent = self.UiObjects.Container :: any
	self.NodesById[node.UniqueId] = node

	table.insert(self.RblxConnections, node.Frame.Container.MouseButton1Down:Connect(function(x: number, y: number)
		for _, comp in node.Components do
			if comp.Behavior ~= "Output" then continue end
			local btn = comp.Frame.TextLabel.Output :: ImageButton
			local pos = btn.AbsolutePosition
			local sz = btn.AbsoluteSize
			if x >= pos.X and x <= pos.X + sz.X and y >= pos.Y and y <= pos.Y + sz.Y then
				return
			end
		end

		local initialPosition = node.Position
		local initialMousePosition = UserInputService:GetMouseLocation()
		local last = node.Position
		local underFrameLast = last
		
		local underFrame = Instance.new("Frame")
		underFrame.Size = UDim2.fromOffset(node.Frame.AbsoluteSize.X, node.Frame.AbsoluteSize.Y)
		underFrame.Position = node.Frame.Position
		underFrame.Transparency = 1
		underFrame.BackgroundColor3 = Color3.new(0,0,0)
		underFrame.ZIndex = -1
		underFrame.Parent = self.UiObjects.Container
		
		TweenService:Create(underFrame, uiTween, {Transparency = .7}):Play()
		
		assets.NodeMove:Play()
		while UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do
			local nodeGoal = GetDragPosition(initialMousePosition, initialPosition, UserInputService:GetMouseLocation())
			if last ~= nodeGoal then
				last = nodeGoal
				SetNodePosition(self, node, nodeGoal, true)
			end

			local underFrameGoal = GetFinalPosition(initialMousePosition, initialPosition, UserInputService:GetMouseLocation(), self.GridSize)

			if underFrameLast ~= underFrameGoal then
				underFrameLast = underFrameGoal
				TweenService:Create(underFrame, uiTween, {Position = UDim2.fromOffset(underFrameGoal.X, underFrameGoal.Y)}):Play()
			end

			task.wait()
		end
		assets.NodeMove:Play()

		TweenService:Create(underFrame, uiTween, {Transparency = 1}):Play()
		task.delay(.5, underFrame.Destroy, underFrame)
		local frameGoal = GetFinalPosition(initialMousePosition, initialPosition, UserInputService:GetMouseLocation(), self.GridSize)
		SetNodePosition(self, node, frameGoal, true)

		assets.NodeMove:Play()
	end))

	for _, component in node.Components do
		if component.Behavior ~= "Output" then continue end
		local outputBtn = component.Frame.TextLabel.Output :: ImageButton
		table.insert(self.RblxConnections, outputBtn.MouseButton1Down:Connect(function()
			if component.BoundConnection then return end
			connectionFactory.beginDraw(component, self.UiObjects.Container, self)
		end))
	end

	return node
end

local function GetComponentByName(node: types.Node, componentName: string): types.Component
	for i, component in node.Components do
		if component.ComponentName == componentName then
			return component
		end
	end

	error(`no node component pairing of {node.NodeId}-{componentName}`)
end

local function RebuildNode(self: types.Scene, serializedNode: types.SerializedNode): types.Node
	local node = CreateNode(self, serializedNode.NodeId, serializedNode.UniqueId)
	SetNodePosition(self, node, serializedNode.Position)

	for i, v in serializedNode.Connections do
		local from = GetComponentByName(self.NodesById[v.From.Node], v.From.Component)
		local to = GetComponentByName(self.NodesById[v.To.Node], v.To.Component)
		CreateConnection(self, from, to)
	end

	for i, v in serializedNode.GenericTypes do
		node.Generics[i] = v
	end

	for i, v in serializedNode.Values do
		local component = GetComponentByName(node, i)
		component.CurrentValue = v
		component.Frame.TextBox.Text = v
	end

	self:UpdateNodeGeneric(node)

	return node
end

local function RemoveNode(self: types.Scene, node: types.Node)
	self.NodesById[node.UniqueId] = nil

	self:RemoveConnectionsForNode(node)
end


local function DetectCyclesDFS(node: types.Node, visited: {[types.Node]: boolean}, inStack: {[types.Node]: boolean}, inCycle: {[types.Node]: boolean})
	if inStack[node] then
		inCycle[node] = true
		return
	end

	if visited[node] then
		return
	end

	visited[node] = true
	inStack[node] = true

	for _, connection in GetAllConnectionsBoundToNode(node) do
		if connection.From.Node == node then
			local nextNode = connection.To.Node
			if nextNode then
				DetectCyclesDFS(nextNode, visited, inStack, inCycle)
				if inCycle[nextNode] then
					inCycle[node] = true
				end
			end
		end
	end

	inStack[node] = nil
end

local scene = {}
scene.__index = scene

function scene.SetZoom(self: types.Scene, zoom: number): ()
	self.GridZoom = zoom
	self.UiObjects.UiScale.Scale = self.GridZoom
end

function scene.SetSnapToGrid(self: types.Scene, enabled: boolean): ()
	self.SnapToGrid = enabled
end

function scene.SnapAllNodesToGrid(self: types.Scene): ()
	for _, node in self.NodesById do
		node.Position = Vector2.new(node.Position.X // self.GridSize * self.GridSize, node.Position.Y // self.GridSize * self.GridSize)
		node.Frame.Position = UDim2.fromOffset(node.Position.X, node.Position.Y)
	end
end

function scene.OrganizeGraph(self: types.Scene): ()
	print("This function is not implimented.")
	return nil :: any
end

function scene.CreateNode(self: types.Scene, nodeId: string): types.Node
	local node = CreateNode(self, nodeId)
	
	self:RegisterTransactionEvent("CreateNode", node)
	
	return node
end

function scene.CreateNodeFromSavableNode(self: types.Scene, savableNode: types.SavableNode): types.Node
	local node = self:CreateNode(savableNode.Id)
	self:SetNodePosition(node, Vector2.new(savableNode.Position.X, savableNode.Position.Y))
	
	for _, component in node.Components do
		if component.Behavior ~= "Variable" and savableNode.Variables[component.ComponentName] then
			continue
		end
		component.CurrentValue = savableNode.Variables[component.ComponentName]
	end
	
	return node
end

function scene.SetNodePosition(self: types.Scene, node: types.Node, position: Vector2): ()
	self:RegisterTransactionEvent("SetNodePosition", {Node = node, oldPosition = node.Position})
	
	SetNodePosition(self, node, position)
end

function scene.RemoveNode(self: types.Scene, node: types.Node): ()
	self:RegisterTransactionEvent("RemovedNode", SerializeNode(node))
	self:RemoveConnectionsForNode(node)
	self.NodesById[node.UniqueId] = nil
	node.Frame:Destroy()
end

function scene.UpdateConnectionsBoundToNode(self: types.Scene, node: types.Node): ()
	for _, connection in GetAllConnectionsBoundToNode(node) do
		self:UpdateConnection(connection)
	end
end

function scene.UpdateNodeGenerics(self: types.Scene, node: types.Node): ()
	for key, value in node.Generics do
		local typeData: types.TypeData = {
			Kind = "Concrete", 
			Set = false,
			Type = value 
		}
		
		for _, component in node.Components do
			if component.GenericId ~= key then
				continue
			end
			
			portTyping.UpdateGeneric(component.Frame.TextLabel:FindFirstChild("Input") or component.Frame.TextLabel:FindFirstChild("Output"), typeData)
		end
	end
end

function scene.SelectNode(self: types.Scene, node: types.Node, additive: boolean?): ()
	if not additive then
		self:ClearSelection()
	end

	table.insert(self.Selection, node)	
	
	node.Frame.UIStroke.Color = Color3.new(0.376471, 0.811765, 1)
end

function scene.SelectRegion(self: types.Scene, c1: Vector2, c2: Vector2, additive: boolean?): ()
	local nodesInRegion = self:QueryRegion(c1, c2)
	
	self:AssignSelection(nodesInRegion)
end

function scene.QueryRegion(self: types.Scene, c1: Vector2, c2: Vector2)
	local hits = {}
	
	if c1.X > c2.X and c1.Y > c2.Y then
		c1, c2 = c2, c1
	elseif c1.X > c2.X then
		c1, c2 = Vector2.new(c2.X, c1.Y), Vector2.new(c1.X, c2.Y) 
	elseif c1.Y > c2.Y then
		c1, c2 = Vector2.new(c1.X, c2.Y), Vector2.new(c2.X, c1.Y)
	end
	
	for i, node in self.NodesById do
		local position = node.Frame.AbsolutePosition
		local size = node.Frame.AbsoluteSize
		local topLeft = position + size/4
		local bottomRight = position + size/4 * 3
		if isPointInRegion(topLeft, c1, c2) or isPointInRegion(bottomRight, c1, c2) then
			table.insert(hits, node)
		end
	end
	
	return hits
end

function scene.AssignSelection(self: types.Scene, newSelection: {types.Node}): ()
	self:ClearSelection()
	
	for i, node in newSelection do
		self:SelectNode(node)
	end
end

function scene.UnselectNode(self: types.Scene, node: types.Node, manualRemoval: boolean?)
	node.Frame.UIStroke.Color = Color3.new(0.541176, 0.537255, 0.584314)

	if manualRemoval then
		return
	end
	
	local value = table.find(self.Selection, node)
	if value then
		table.remove(self.Selection, value)
	end
end

function scene.UnselectionRegion(self: types.Scene, c1: Vector2, c2: Vector2)
	for i, node in self:QueryRegion(c1, c2) do
		self:UnselectNode(node)
	end
end

function scene.ClearSelection(self: types.Scene): ()
	for i, node in self.Selection do
		self:UnselectNode(node, true)
	end
	
	self.Selection = {}
end

function scene.CloneSelection(self: types.Scene): {types.Node}
	print("This function is not implimented.")
	return nil :: any
end

function scene.DeleteSelection(self: types.Scene): ()
	self:BeginTransaction("Deletion")
	
	for i, node in self.Selection do
		self:RemoveNode(node)
	end
	
	self.Selection = {}
	
	self:EndTransaction()
end

function scene.CanCreateConnection(self: types.Scene, from: types.Component, to: types.Component): boolean
	return portTyping.DoTypesMatch(from.Type, to.Type) and not from.BoundConnection and not to.BoundConnection
end

function scene.CreateConnection(self: types.Scene, from: types.Component, to: types.Component): (types.Connection)
	local connection = CreateConnection(self, from, to)
	self:RegisterTransactionEvent("CreateConnection", weakReference({Connection = connection}))
	return connection
end

function scene.RemoveConnection(self: types.Scene, connection: types.Connection): ()
	self:RegisterTransactionEvent("RemoveConnection", weakReference({From = connection.From, To = connection.To}))
	RemoveConnection(self, connection)
end

function scene.UpdateConnection(self: types.Scene, connection: types.Connection): ()
	connectionFactory.update(connection, self.UiObjects.Container)
end

function scene.RemoveConnectionsForNode(self: types.Scene, node: types.Node): ()
	for i, component in node.Components do
		if component.BoundConnection then
			self:RemoveConnection(component.BoundConnection)
		end
	end
end

function scene.ValidateConnection(self: types.Scene, connection: types.Connection): boolean
	local fromType = GetTypeFromCompnent(connection.From.Component)
	local toType = GetTypeFromCompnent(connection.To.Component)
	
	if not portTyping.DoTypesMatch(fromType, toType) then
		RemoveConnection(self, connection)
		return false
	end
	
	return true
end

function scene.ValidateAllConnections(self: types.Scene, node: types.Node?): { Pass: {types.Connection}, Fail: {types.Connection} }
	local connections = node and GetAllConnectionsBoundToNode(node) or self.Connections	
	local pass = {}
	local fail = {}

	for _, connection in connections do
		if self:ValidateConnection(connection) then
			table.insert(pass, connection)
			continue
		end
		table.insert(fail, connection)
	end


	return {Pass = pass, Fail = fail}
end

function scene.GetRelativePositionFromAbsolutePosition(self: types.Scene, absolute: Vector2): UDim2
	local relative = absolute - self.UiObjects.Container.AbsolutePosition 
	return UDim2.fromOffset(relative.X, relative.Y)
end

function scene.SaveCurrentGraph(self: types.Scene): types.SavableSpell
	local nodes = {}
	
	for i, v in self.NodesById do
		table.insert(nodes, v)
	end
	
	return compiler.Serialize(nodes, self.Connections)
end

function scene.LoadSavedGraph(self: types.Scene, graph: types.SavableSpell): ()
	local holding = {}
	
	for i, node in graph.Nodes do
		holding[i] = self:CreateNodeFromSavableNode(node)
	end
	
	for i, connection in graph.Connections do
		local from = GetComponentByName(holding[connection.From], connection.FromPort)
		local to = GetComponentByName(holding[connection.To], connection.ToPort)
		
		if from and to and self:CanCreateConnection(from, to)then
			self:CreateConnection(from, to)
		end
	end
end

local UndoFunctions: {[string]: (self: types.Scene, any) -> ()} = {
	
}
local RedoFunctions: {[string]: (self: types.Scene, any) -> ()} = {
	
}

function scene.Undo(self: types.Scene): ()
	local currentTransaction = self.Transactions[self.CurrentTransactionIndex]
	
	for i, action in currentTransaction.Actions do
		local undoFunc = UndoFunctions[action.Name]
		undoFunc(self, action.Value)
	end
	
	self.CurrentTransactionIndex -= 1
end

function scene.Redo(self: types.Scene): ()
	self.CurrentTransactionIndex += 1
	
	local currentTransaction = self.Transactions[self.CurrentTransactionIndex]
	
	for i, action in currentTransaction.Actions do
		local redoFunc = RedoFunctions[action.Name]
		redoFunc(self, action.Value)
	end
end

function scene.CanUndo(self: types.Scene): boolean
	return self.CurrentTransactionIndex > 0
end

function scene.CanRedo(self: types.Scene): boolean
	return self.CurrentTransactionIndex < #self.Transactions
end

function scene.BeginTransaction(self: types.Scene, label: string?): ()
	if self.CurrentTransactionId then
		self:EndTransaction()
	end
	
	self.HasUnsavedChanges = true
	
	self.CurrentTransactionId = label or "Fallback"
end

function scene.RegisterTransactionEvent(self: types.Scene, event: string, value: any?): ()
	local ownTransaction = not self.CurrentTransactionId
	if ownTransaction then
		self:BeginTransaction(event)	
	end
	
	table.insert(self.CurrentTransactionStorage, {
		Name = event,
		Value = value
	})
	
	if ownTransaction then
		self:EndTransaction()
	end
end

function scene.EndTransaction(self: types.Scene): ()
	if not self.CurrentTransactionId then
		return
	end
	
	if self:CanRedo() then
		for i = #self.Transactions, self.CurrentTransactionIndex, -1 do
			table.remove(self.Transactions, i)
		end
	end

	local transaction: types.Transaction = {
		TransactionName = self.CurrentTransactionId,
		Actions = self.CurrentTransactionStorage
	}
	
	self.CurrentTransactionId = nil
	self.CurrentTransactionStorage = {}
	
	table.insert(self.Transactions, transaction)
	self.CurrentTransactionIndex = #self.Transactions
end

function scene.SuspendLayout(self: types.Scene): ()
	self.SimulationSuspended = true
end

function scene.ResumeLayout(self: types.Scene): ()
	self.SimulationSuspended = false
end




function scene.DetectCycles(self: types.Scene): {types.Node}
	local visited = {}
	local inStack = {}
	local inCycle = {}

	for _, node in self.NodesById do
		if not visited[node] then
			DetectCyclesDFS(node, visited, inStack, inCycle)
		end
	end

	local cycles = {}
	for node, _ in inCycle do
		table.insert(cycles, node)
	end

	return cycles
end


function scene.GetConnectedSubgraph(self: types.Scene, startNode: types.Node): {types.Node}
	local graph = {}
	local visited = {}
	local stack = {}

	for _, connection in GetAllConnectionsBoundToNode(startNode) do
		if connection.Type == "ControlFlow" and connection.From.Node == startNode then
			table.insert(stack, connection.To.Node)
		end
	end

	while #stack > 0 do
		local node= table.remove(stack) :: types.Node

		if visited[node] then
			continue
		end
		visited[node] = true
		
		table.insert(graph, node)

		for _, connection in GetAllConnectionsBoundToNode(node) do
			if connection.Type ~= "ControlFlow" then
				local nextNode = connection.To.Node

				if nextNode and not visited[nextNode] then
					table.insert(stack, nextNode)
				end
			end
		end
	end

	return graph
end


function scene.Clear(self: types.Scene): ()
	for i, connection in self.RblxConnections do
		connection:Disconnect()
	end
	
	self.UiObjects.ScreenGui:Destroy()
	
	table.clear(self)
end

local function UpdateNodeList(self: types.Scene)
		
end

local function SetConnections(connectionFrame: Frame, components: {types.ComponentData})
	for i, component in components do
		if component.Behavior == "Variable" then
			continue
		end
		
		local frame: typeof(assets.ConnectionOutput)
		
		if component.Behavior == "Input" then
			frame = assets.ConnectionInput:Clone() :: any
			frame.LayoutOrder = component.Position - 100
		else
			frame = assets.ConnectionOutput:Clone() 
			frame.LayoutOrder = component.Position + 100
		end
		
		frame.Type.Text = portTyping.SetType(frame.Image, component.TypeData)
		frame.Parent = connectionFrame
	end
end

local function RegisterNodeComponents(self: types.Scene, node: types.Node)
	for _, component in node.Components do
		if component.Behavior ~= "Variable" then
			continue
		end
		
		local textBox = component.Frame.TextBox
		
		table.insert(self.RblxConnections, textBox.FocusLost:Connect(function(enterPressed: boolean, inputThatCausedFocusLoss: InputObject) 
			local validatedResult = validator.Validate(component.Type, textBox.Text)
			if validatedResult then
				local value = tostring(validatedResult)
				textBox.Text = value
				component.CurrentValue = value
			else
				textBox.Text = ""
				component.CurrentValue = component.DefaultValue
			end
		end))
	end
end

local function BuildNodeList(self: types.Scene)
	local scrollingFrame = self.UiObjects.NodeList:FindFirstChild("NodeList") :: ScrollingFrame
	
	for i, nodeData in register.data do
		local frame = assets.NodeListContainer:Clone()
		frame.Name = nodeData.NodeGroup .. nodeData.NodeId
		frame.BackgroundColor3 = frame.BackgroundColor3:Lerp(nodeData.NodeColor, .2)
		
		frame.TitleContainer.NodeName.Text = nodeData.NodeId
		frame.NodeClass.Text = nodeData.NodeGroup
		frame.NodeData.Text = nodeData.ShortDescription
		frame.NodeData.Complexity.TextLabel.Text = `Complexity: {nodeData.Complexity}`
		frame.NodeData.ManaCost.TextLabel.Text = `Mama: {nodeData.ManaCost}`
		
		SetConnections(frame.TitleContainer.Connections, nodeData.Components)
		
		table.insert(self.RblxConnections, frame.NodeData["Insert Node"].MouseButton1Click:Connect(function() 
			self.UiObjects.NodeList.Visible = false
			local node = self:CreateNode(nodeData.NodeId)
			node.Position = Vector2.new(0,0)
			SetNodePosition(self, node, SnapToGrid(Vector2.new(node.Frame.AbsolutePosition.X, node.Frame.AbsolutePosition.Y), self.GridSize), true)
			RegisterNodeComponents(self, node)
		end))

		frame.Parent = scrollingFrame
	end
	
	local size = 0

	for i, frame in scrollingFrame:GetChildren() do
		if frame:IsA("Frame") then
			size += frame.AbsoluteSize.Y
		end
	end

	scrollingFrame.CanvasSize = UDim2.fromOffset(0, size)
end

local function update(self: types.Scene, dt: number)
	if self.SimulationSuspended then
		return
	end
	for _, connection in self.Connections do
		connectionFactory.update(connection, self.UiObjects.Container)
	end
end

local function BuildConnections(self: types.Scene)
	local screenGui = self.UiObjects.ScreenGui :: typeof(assets.ScreenGui)
	
	table.insert(self.RblxConnections, screenGui.Frame.NewNode.MouseButton1Click:Connect(function() 
		screenGui.NodeList.Visible = not screenGui.NodeList.Visible
	end))
	
	table.insert(self.RblxConnections, RunService.Heartbeat:Connect(function(deltaTime: number) 
		update(self, deltaTime)	
	end))
	
	local slider = screenGui.Viewport.Slider
	
	table.insert(self.RblxConnections, slider.MouseEnter:Connect(function(x: number, y: number) 
		if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
			return
		end
		TweenService:Create(slider.Frame, uiTween, {Size = UDim2.new(0, 5, 1, 0)}):Play()
	end))
	
	table.insert(self.RblxConnections, slider.MouseLeave:Connect(function(x: number, y: number) 
		if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
			return
		end
		TweenService:Create(slider.Frame, uiTween, {Size = UDim2.new(0, 2, 1, 0)}):Play()
	end))
	
	table.insert(self.RblxConnections, slider.MouseButton1Down:Connect(function(x: number, y: number)
		TweenService:Create(slider.Frame, uiTween, {Size = UDim2.new(0, 5, 1, 0)}):Play()
		
		local origin = UserInputService:GetMouseLocation().X
		local originalValue = 1 - screenGui.Viewport.Size.X.Scale
		local viewportSize = camera.ViewportSize.X
		local last = origin
		
		while UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do
			local current = UserInputService:GetMouseLocation().X
			
			if last ~= current then
				local result = 1 - math.clamp((current - origin)/viewportSize + originalValue, .05, .95)
				screenGui.Viewport.Size = UDim2.new(result, 0, 1, 0)
				last = current
			end
			
			task.wait()
		end
		
		TweenService:Create(slider.Frame, uiTween, {Size = UDim2.new(0, 2, 1, 0)}):Play()
	end))
	
	table.insert(self.RblxConnections, screenGui.Viewport.Container.Execute.MouseButton1Click:Connect(function() 
		self.Signals.Run:fire()	
	end))
end

function scene.new(spellName: string?, existingGraph: types.SavableSpell?): types.Scene
	local screenGui = assets.ScreenGui:Clone()
	screenGui.Parent = player.PlayerGui

	local viewportCamera = Instance.new("Camera")
	viewportCamera.Parent = screenGui.Viewport
	screenGui.Viewport.CurrentCamera = viewportCamera

	local sceneobject = setmetatable({
		SpellName = spellName or "Unnamed Spell",
		LastSave = os.clock(),
		HasUnsavedChanges = false,
		
		GridZoom = 1,
		DisplayZoom = 1,
		DisplayAngle = 30,
		DisplayRotation = 0,
		DisplayLastInteraction = 0, 
		
		Complexity = 0,
		SnapToGrid = true,
		GridSize = 24,
		
		UiObjects = {
			UiScale = screenGui.Frame.ImageLabel.UIScale,
			Container = screenGui.Frame.ImageLabel,
			Viewport = screenGui.Viewport,
			ViewportCamera = viewportCamera,
			NodeList = screenGui.NodeList,
			ScreenGui = screenGui
		},
		
		Signals = {
			Run = signal.new(),
			Stop = signal.new()
		},
		
		SimulatonSuspended = false,
		
		CurrentContext = nil,
		CurrentTransactionIndex = 0,
		CurrentTransactionId = nil,
		
		CurrentTransactionStorage = {},
		Transactions = {},
		
		NodesById = {},
		Connections = {},
		Selection = {},
		
		RblxConnections = {}
	}, scene) :: types.Scene
	
	BuildConnections(sceneobject)
	BuildNodeList(sceneobject)
	
	if existingGraph then
		sceneobject:LoadSavedGraph(existingGraph)
	end
	
	return sceneobject
end

return scene
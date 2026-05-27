--!strict
local GuiService = game:GetService("GuiService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local system = ReplicatedStorage.SpellSystem
local types = require(system.Types)
local portTypes = require(system.Client.Data.PortTypes)

local guiInset = GuiService:GetGuiInset()

local factory = {}

local function getTypeColor(typeData: types.TypeData): Color3
	if typeData.Kind == "ControlFlow" then
		return portTypes["ControlFlow"].Color
	elseif typeData.Kind == "Concrete" then
		local portType = portTypes[typeData.Type]
		if portType then
			return portType.Color
		end
	end
	return portTypes["Generic"].Color
end

local function resolveColor(from: types.Component, to: types.Component?): Color3
	local typeData = from.Type
	if typeData.Kind == "Generic" and to then
		typeData = to.Type
	end
	return getTypeColor(typeData)
end

-- Path2D control points are in the container's pre-scale coordinate space.
-- AbsolutePosition is in screen space; divide the offset by the UIScale to convert.
local function makeControlPoints(fromAbs: Vector2, toAbs: Vector2, container: GuiObject): {Path2DControlPoint}
	local containerPos = container.AbsolutePosition
	local uiScale = container:FindFirstChildOfClass("UIScale")
	local scale = if uiScale then (uiScale :: UIScale).Scale else 1

	local fromRel = (fromAbs - containerPos) / scale
	local toRel = (toAbs - containerPos) / scale
	local dx = math.abs(fromRel.X - toRel.X)
	local strength = math.clamp(dx * 0.8, 80, 300)

	local fromCP = Path2DControlPoint.new(UDim2.fromOffset(fromRel.X, fromRel.Y))
	fromCP.RightTangent = UDim2.fromOffset(strength, 0)

	local toCP = Path2DControlPoint.new(UDim2.fromOffset(toRel.X, toRel.Y))
	toCP.LeftTangent = UDim2.fromOffset(-strength, 0)

	return {fromCP, toCP}
end

function factory.update(connection: types.Connection, container: GuiObject)
	local outputBtn = connection.From.Component.Frame.TextLabel.Output :: ImageButton
	local inputBtn = connection.To.Component.Frame.TextLabel.Input :: ImageButton
	local fromAbs = outputBtn.AbsolutePosition + outputBtn.AbsoluteSize / 2
	local toAbs = inputBtn.AbsolutePosition + inputBtn.AbsoluteSize / 2
	connection.Path2D:SetControlPoints(makeControlPoints(fromAbs, toAbs, container))
end

function factory.new(from: types.Component, to: types.Component, container: GuiObject): types.Connection
	local connectionType: "Data" | "ControlFlow" = if from.Type.Kind == "ControlFlow" then "ControlFlow" else "Data"

	local path2d = Instance.new("Path2D")
	path2d.Color3 = resolveColor(from, to)
	path2d.Thickness = 3
	path2d.Parent = container

	local connection: types.Connection = {
		Path2D = path2d,
		From = { Node = from.Parent, Component = from },
		To = { Node = to.Parent, Component = to },
		Type = connectionType,
	}

	from.BoundConnection = connection
	to.BoundConnection = connection

	factory.update(connection, container)
	return connection
end

local SNAP_RADIUS = 40

-- Starts a ghost Path2D from fromComponent's output port that follows the mouse.
-- Snaps to the nearest compatible input port within SNAP_RADIUS pixels.
-- On mouse release, creates a real connection at the snap target (or port under cursor).
-- Returns a cleanup function that cancels the draw early if needed.
function factory.beginDraw(fromComponent: types.Component, container: GuiObject, scene: types.Scene): () -> ()
	local outputBtn = fromComponent.Frame.TextLabel.Output :: ImageButton
	local color = getTypeColor(fromComponent.Type)

	local ghost = Instance.new("Path2D")
	ghost.Color3 = color:Lerp(Color3.new(1, 1, 1), 0.3)
	ghost.Thickness = 3
	ghost.Parent = container

	local fromAbs = outputBtn.AbsolutePosition + outputBtn.AbsoluteSize / 2
	ghost:SetControlPoints(makeControlPoints(fromAbs, fromAbs, container))

	local done = false
	local snapTarget: types.Component? = nil
	local heartbeat: RBXScriptConnection
	local inputEnded: RBXScriptConnection

	local function cleanup()
		if done then return end
		done = true
		heartbeat:Disconnect()
		inputEnded:Disconnect()
		ghost:Destroy()
	end

	heartbeat = RunService.Heartbeat:Connect(function()
		if done then return end
		local from = outputBtn.AbsolutePosition + outputBtn.AbsoluteSize / 2
		local mouseAbs = UserInputService:GetMouseLocation() - GuiService:GetGuiInset()

		local bestDist = SNAP_RADIUS
		local best: types.Component? = nil

		for _, node in scene.NodesById do
			for _, component in node.Components do
				if component.Behavior ~= "Input" then continue end
				if not scene:CanCreateConnection(fromComponent, component) then continue end
				local btn = component.Frame.TextLabel.Input :: ImageButton
				local center = btn.AbsolutePosition + btn.AbsoluteSize / 2
				local dist = (mouseAbs - center).Magnitude
				if dist < bestDist then
					bestDist = dist
					best = component
				end
			end
		end

		snapTarget = best

		local endpoint = if best then
			(best.Frame.TextLabel.Input :: ImageButton).AbsolutePosition
				+ (best.Frame.TextLabel.Input :: ImageButton).AbsoluteSize / 2
			else mouseAbs

		ghost:SetControlPoints(makeControlPoints(from, endpoint, container))
	end)

	inputEnded = UserInputService.InputEnded:Connect(function(input: InputObject)
		if input.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
		if done then return end

		local target = snapTarget

		if not target then
			local mousePos = UserInputService:GetMouseLocation() - GuiService:GetGuiInset()
			for _, node in scene.NodesById do
				for _, component in node.Components do
					if component.Behavior ~= "Input" then continue end
					local btn = component.Frame.TextLabel.Input :: ImageButton
					local pos = btn.AbsolutePosition
					local size = btn.AbsoluteSize
					if mousePos.X >= pos.X and mousePos.X <= pos.X + size.X
						and mousePos.Y >= pos.Y and mousePos.Y <= pos.Y + size.Y then
						target = component
						break
					end
				end
				if target then break end
			end
		end

		cleanup()

		if target and scene:CanCreateConnection(fromComponent, target) then
			scene:CreateConnection(fromComponent, target)
		end
	end)

	return cleanup
end

return factory

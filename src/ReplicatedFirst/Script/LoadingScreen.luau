--!strict
local contentProvider = game:GetService("ContentProvider")
local players = game:GetService("Players")
local replicatedStorage = game:GetService("ReplicatedStorage")
local runService = game:GetService("RunService")
local tweenService = game:GetService("TweenService")

local screenGui = Instance.new("ScreenGui")
screenGui.Enabled = false
screenGui.IgnoreGuiInset = true
screenGui.DisplayOrder = 11

local frame = Instance.new("Frame")
frame.Size = UDim2.new(1,0,1,0)
frame.BackgroundColor3 = Color3.new(0.196078, 0.196078, 0.196078)
frame.Parent = screenGui

local childFrame = Instance.new("Frame")
childFrame.AnchorPoint = Vector2.new(.5, 1)
childFrame.Position = UDim2.new(.5, 0, 1, -50)
childFrame.Size = UDim2.new(.3, 0, .1)
childFrame.Transparency = 1	
childFrame.Parent = frame

local left = Instance.new("Frame")
left.AnchorPoint = Vector2.new(.5,.5)
left.Size = UDim2.fromOffset(25, 25)
left.Position = UDim2.new(.5, -100, .5, 0)
left.Parent = childFrame

local center = Instance.new("Frame")
center.AnchorPoint = Vector2.new(.5,.5)
center.Size = UDim2.fromOffset(25, 25)
center.Position = UDim2.new(.5, 0, .5, 0)
center.Parent = childFrame

local right = Instance.new("Frame")
right.AnchorPoint = Vector2.new(.5,.5)
right.Size = UDim2.fromOffset(25, 25)
right.Position = UDim2.new(.5, 100, .5, 0)
right.Parent = childFrame

screenGui.Parent = (players.LocalPlayer :: Player).PlayerGui
screenGui.Enabled = true

local function getPosition(offset: number): (number, number)
	return math.cos(offset)	* 50 - 10, math.sin(offset) * 20
end

local t = 0
runService:BindToRenderStep("LoadingScreen", 1, function(dt: number)
	t += dt * 6
	local lp, lr = getPosition(t)
	left.Position = UDim2.new(.5, -100, .5, lp)
	left.Rotation = lr

	local mp, mr = getPosition(t + math.pi * (1 / 3))
	center.Position = UDim2.new(.5, 0, .5, mp)
	center.Rotation = mr

	local rp, rr = getPosition(t + math.pi * (2 / 3))
	right.Position = UDim2.new(.5, 100, .5, rp)
	right.Rotation = rr
end)

if not game:IsLoaded() then
	game.Loaded:Wait()
end

contentProvider:PreloadAsync(replicatedStorage:GetDescendants())

return function()
	local ti = TweenInfo.new(.5)
	tweenService:Create(frame, ti, {Transparency = 1}):Play()
	tweenService:Create(childFrame, TweenInfo.new(1), {Position = UDim2.new(.5, 0, 1.3, 50)}):Play()
	tweenService:Create(left, ti, {Transparency = 1}):Play()
	tweenService:Create(center, ti, {Transparency = 1}):Play()
	tweenService:Create(right, ti, {Transparency = 1}):Play()

	task.wait(.5)
	runService:UnbindFromRenderStep("LoadingScreen")
	screenGui:Destroy()
end
local Assets = Instance.new("Folder")
Assets.Name = "Assets"
Assets.Parent = game:GetService("ReplicatedStorage"):WaitForChild("SpellSystem"):WaitForChild("Client")

local NodeListContainer = Instance.new("Frame")
NodeListContainer.Name = "NodeListContainer"
NodeListContainer.AutomaticSize = Enum.AutomaticSize.Y
NodeListContainer.Size = UDim2.new(1.00, 0.00, 0.00, 48.00)
NodeListContainer.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
NodeListContainer.BorderSizePixel = 0
NodeListContainer.BackgroundTransparency = 0.5
NodeListContainer.BackgroundColor3 = Color3.new(0.00, 0.00, 0.00)
NodeListContainer.Parent = Assets

local TitleContainer = Instance.new("Frame")
TitleContainer.Name = "TitleContainer"
TitleContainer.Size = UDim2.new(0.00, 0.00, 0.00, 22.00)
TitleContainer.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
TitleContainer.Position = UDim2.new(0.00, 6.00, 0.00, 0.00)
TitleContainer.BorderSizePixel = 0
TitleContainer.BackgroundTransparency = 1
TitleContainer.BackgroundColor3 = Color3.new(1.00, 1.00, 1.00)
TitleContainer.Parent = NodeListContainer

local NodeName = Instance.new("TextLabel")
NodeName.Name = "NodeName"
NodeName.BorderSizePixel = 0
NodeName.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
NodeName.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
NodeName.TextXAlignment = Enum.TextXAlignment.Left
NodeName.TextSize = 18
NodeName.Size = UDim2.new(0.00, 0.00, 0.00, 20.00)
NodeName.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
NodeName.Text = "Create Bounded Field"
NodeName.TextColor3 = Color3.new(1.00, 1.00, 1.00)
NodeName.AutomaticSize = Enum.AutomaticSize.X
NodeName.BackgroundTransparency = 1
NodeName.Position = UDim2.new(0.00, 6.00, 0.00, 0.00)
NodeName.Parent = TitleContainer

local Connections = Instance.new("Frame")
Connections.Name = "Connections"
Connections.Size = UDim2.new(0.00, 205.00, 0.00, 20.00)
Connections.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
Connections.Position = UDim2.new(1.00, 0.00, 0.00, 18.00)
Connections.BorderSizePixel = 0
Connections.BackgroundTransparency = 1
Connections.BackgroundColor3 = Color3.new(1.00, 1.00, 1.00)
Connections.Parent = TitleContainer

local Arrow = Instance.new("ImageButton")
Arrow.Name = "Arrow"
Arrow.Active = false
Arrow.BorderSizePixel = 0
Arrow.BackgroundColor3 = Color3.new(0.55, 0.88, 1.00)
Arrow.Selectable = false
Arrow.AnchorPoint = Vector2.new(1.00, 0.50)
Arrow.Image = "rbxassetid://134464243643779"
Arrow.Size = UDim2.new(0.00, 16.00, 0.00, 16.00)
Arrow.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
Arrow.BackgroundTransparency = 1
Arrow.Position = UDim2.new(1.00, -3.00, 0.50, 1.00)
Arrow.Parent = Connections

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.FillDirection = Enum.FillDirection.Horizontal
UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
UIListLayout.Padding = UDim.new(0.00, 10.00)
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Parent = Connections

local NodeData = Instance.new("TextLabel")
NodeData.Name = "NodeData"
NodeData.TextWrapped = true
NodeData.BorderSizePixel = 0
NodeData.TextYAlignment = Enum.TextYAlignment.Top
NodeData.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
NodeData.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
NodeData.TextXAlignment = Enum.TextXAlignment.Left
NodeData.TextSize = 14
NodeData.Size = UDim2.new(1.00, -12.00, 0.00, 28.00)
NodeData.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
NodeData.Text = "This is the constructor node for Bounded Fields. It takes an Entity as its origin and an optional Size vector, and is used to define areas for targeting, detection, and spatial effects. TestTestTestTestTestTestTestTestTestTestTestTestTestTest"
NodeData.TextColor3 = Color3.new(1.00, 1.00, 1.00)
NodeData.AutomaticSize = Enum.AutomaticSize.Y
NodeData.BackgroundTransparency = 1
NodeData.Position = UDim2.new(0.00, 6.00, 0.00, 35.00)
NodeData.Parent = NodeListContainer

local Complexity = Instance.new("Frame")
Complexity.Name = "Complexity"
Complexity.ClipsDescendants = true
Complexity.AnchorPoint = Vector2.new(1.00, 1.00)
Complexity.Size = UDim2.new(0.00, 120.00, 0.00, 20.00)
Complexity.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
Complexity.Position = UDim2.new(1.00, 0.00, 1.00, 26.00)
Complexity.BorderSizePixel = 0
Complexity.BackgroundTransparency = 0.800000011920929
Complexity.BackgroundColor3 = Color3.new(0.00, 0.00, 0.00)
Complexity.Parent = NodeData

local TextLabel = Instance.new("TextLabel")
TextLabel.BorderSizePixel = 0
TextLabel.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
TextLabel.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
TextLabel.TextSize = 14
TextLabel.Size = UDim2.new(1.00, 0.00, 1.00, 0.00)
TextLabel.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
TextLabel.Text = "Complexity:  5"
TextLabel.TextColor3 = Color3.new(1.00, 1.00, 1.00)
TextLabel.BackgroundTransparency = 1
TextLabel.Position = UDim2.new(0.00, 0.00, 0.00, -1.00)
TextLabel.Parent = Complexity

local UIStroke = Instance.new("UIStroke")
UIStroke.Color = Color3.new(0.54, 0.54, 0.58)
UIStroke.Thickness = 2
UIStroke.Parent = Complexity

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0.00, 4.00)
UICorner.Parent = Complexity

local Insert_Node = Instance.new("ImageButton")
Insert_Node.Name = "Insert Node"
Insert_Node.Active = false
Insert_Node.BorderSizePixel = 0
Insert_Node.BackgroundColor3 = Color3.new(0.25, 0.25, 0.51)
Insert_Node.Selectable = false
Insert_Node.AnchorPoint = Vector2.new(0.00, 1.00)
Insert_Node.Size = UDim2.new(0.00, 96.00, 0.00, 20.00)
Insert_Node.ClipsDescendants = true
Insert_Node.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
Insert_Node.Position = UDim2.new(0.00, 2.00, 1.00, 26.00)
Insert_Node.Parent = NodeData

local UIStroke_1 = Instance.new("UIStroke")
UIStroke_1.Color = Color3.new(0.54, 0.54, 0.58)
UIStroke_1.Thickness = 2
UIStroke_1.Parent = Insert_Node

local TextLabel_1 = Instance.new("TextLabel")
TextLabel_1.BorderSizePixel = 0
TextLabel_1.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
TextLabel_1.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
TextLabel_1.TextSize = 14
TextLabel_1.Size = UDim2.new(1.00, 0.00, 1.00, 0.00)
TextLabel_1.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
TextLabel_1.Text = "Insert Node"
TextLabel_1.TextColor3 = Color3.new(1.00, 1.00, 1.00)
TextLabel_1.BackgroundTransparency = 1
TextLabel_1.Position = UDim2.new(0.00, 0.00, 0.00, -1.00)
TextLabel_1.Parent = Insert_Node

local UICorner_1 = Instance.new("UICorner")
UICorner_1.CornerRadius = UDim.new(0.00, 4.00)
UICorner_1.Parent = Insert_Node

local ManaCost = Instance.new("Frame")
ManaCost.Name = "ManaCost"
ManaCost.ClipsDescendants = true
ManaCost.AnchorPoint = Vector2.new(1.00, 1.00)
ManaCost.Size = UDim2.new(0.00, 71.00, 0.00, 20.00)
ManaCost.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
ManaCost.Position = UDim2.new(1.00, -134.00, 1.00, 26.00)
ManaCost.BorderSizePixel = 0
ManaCost.BackgroundTransparency = 0.800000011920929
ManaCost.BackgroundColor3 = Color3.new(0.00, 0.00, 0.00)
ManaCost.Parent = NodeData

local TextLabel_2 = Instance.new("TextLabel")
TextLabel_2.BorderSizePixel = 0
TextLabel_2.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
TextLabel_2.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
TextLabel_2.TextSize = 14
TextLabel_2.Size = UDim2.new(1.00, 0.00, 1.00, 0.00)
TextLabel_2.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
TextLabel_2.Text = "Mana: 5"
TextLabel_2.TextColor3 = Color3.new(1.00, 1.00, 1.00)
TextLabel_2.BackgroundTransparency = 1
TextLabel_2.Position = UDim2.new(0.00, 0.00, 0.00, -1.00)
TextLabel_2.Parent = ManaCost

local UIStroke_2 = Instance.new("UIStroke")
UIStroke_2.Color = Color3.new(0.54, 0.54, 0.58)
UIStroke_2.Thickness = 2
UIStroke_2.Parent = ManaCost

local UICorner_2 = Instance.new("UICorner")
UICorner_2.CornerRadius = UDim.new(0.00, 4.00)
UICorner_2.Parent = ManaCost

local More_Details = Instance.new("ImageButton")
More_Details.Name = "More Details"
More_Details.Active = false
More_Details.BorderSizePixel = 0
More_Details.BackgroundColor3 = Color3.new(0.25, 0.25, 0.51)
More_Details.Selectable = false
More_Details.AnchorPoint = Vector2.new(0.00, 1.00)
More_Details.Size = UDim2.new(0.00, 144.00, 0.00, 20.00)
More_Details.ClipsDescendants = true
More_Details.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
More_Details.Position = UDim2.new(0.00, 110.00, 1.00, 26.00)
More_Details.Parent = NodeData

local UIStroke_3 = Instance.new("UIStroke")
UIStroke_3.Color = Color3.new(0.54, 0.54, 0.58)
UIStroke_3.Thickness = 2
UIStroke_3.Parent = More_Details

local TextLabel_3 = Instance.new("TextLabel")
TextLabel_3.BorderSizePixel = 0
TextLabel_3.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
TextLabel_3.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
TextLabel_3.TextSize = 14
TextLabel_3.Size = UDim2.new(1.00, 0.00, 1.00, 0.00)
TextLabel_3.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
TextLabel_3.Text = "View More Details"
TextLabel_3.TextColor3 = Color3.new(1.00, 1.00, 1.00)
TextLabel_3.BackgroundTransparency = 1
TextLabel_3.Position = UDim2.new(0.00, 0.00, 0.00, -1.00)
TextLabel_3.Parent = More_Details

local UICorner_3 = Instance.new("UICorner")
UICorner_3.CornerRadius = UDim.new(0.00, 4.00)
UICorner_3.Parent = More_Details

local SpacingFrame = Instance.new("Frame")
SpacingFrame.Name = "SpacingFrame"
SpacingFrame.Size = UDim2.new(0.00, 1.00, 0.00, 1.00)
SpacingFrame.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
SpacingFrame.Position = UDim2.new(0.00, 0.00, 1.00, 32.00)
SpacingFrame.BorderSizePixel = 0
SpacingFrame.BackgroundTransparency = 1
SpacingFrame.BackgroundColor3 = Color3.new(1.00, 1.00, 1.00)
SpacingFrame.Parent = NodeData

local NodeClass = Instance.new("TextLabel")
NodeClass.Name = "NodeClass"
NodeClass.BorderSizePixel = 0
NodeClass.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
NodeClass.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
NodeClass.AnchorPoint = Vector2.new(1.00, 0.00)
NodeClass.TextXAlignment = Enum.TextXAlignment.Left
NodeClass.TextSize = 14
NodeClass.Size = UDim2.new(0.00, 0.00, 0.00, 20.00)
NodeClass.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
NodeClass.Text = "Bounded Field"
NodeClass.TextColor3 = Color3.new(1.00, 1.00, 1.00)
NodeClass.AutomaticSize = Enum.AutomaticSize.X
NodeClass.BackgroundTransparency = 1
NodeClass.Position = UDim2.new(1.00, -4.00, 0.00, -1.00)
NodeClass.Parent = NodeListContainer

local Output = Instance.new("Frame")
Output.Name = "Output"
Output.LayoutOrder = 5
Output.ClipsDescendants = true
Output.Size = UDim2.new(1.00, 0.00, 0.00, 24.00)
Output.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
Output.Position = UDim2.new(0.00, 0.00, 0.00, 24.00)
Output.BorderSizePixel = 0
Output.BackgroundColor3 = Color3.new(0.22, 0.22, 0.22)
Output.Parent = Assets

local TextLabel_4 = Instance.new("TextLabel")
TextLabel_4.BorderSizePixel = 0
TextLabel_4.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
TextLabel_4.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
TextLabel_4.TextSize = 14
TextLabel_4.Size = UDim2.new(1.00, 0.00, 0.00, 24.00)
TextLabel_4.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
TextLabel_4.Text = "Bounded Field"
TextLabel_4.TextColor3 = Color3.new(1.00, 1.00, 1.00)
TextLabel_4.BackgroundTransparency = 1
TextLabel_4.Position = UDim2.new(0.00, 0.00, 0.00, -1.00)
TextLabel_4.Parent = Output

local Output_1 = Instance.new("ImageButton")
Output_1.Name = "Output"
Output_1.Active = false
Output_1.BorderSizePixel = 0
Output_1.BackgroundColor3 = Color3.new(0.55, 0.88, 1.00)
Output_1.Selectable = false
Output_1.AnchorPoint = Vector2.new(1.00, 0.50)
Output_1.Size = UDim2.new(0.00, 16.00, 0.00, 16.00)
Output_1.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
Output_1.BackgroundTransparency = 1
Output_1.Position = UDim2.new(1.00, -3.00, 0.50, 1.00)
Output_1.Parent = TextLabel_4

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
ScreenGui.Parent = Assets

local NodeList = Instance.new("CanvasGroup")
NodeList.Name = "NodeList"
NodeList.ZIndex = 2
NodeList.BorderSizePixel = 0
NodeList.BackgroundColor3 = Color3.new(0.29, 0.29, 0.36)
NodeList.Size = UDim2.new(0.00, 600.00, 0.00, 360.00)
NodeList.Visible = false
NodeList.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
NodeList.Position = UDim2.new(0.00, 300.00, 0.00, 126.00)
NodeList.Parent = ScreenGui

local InputSink = Instance.new("ImageButton")
InputSink.Name = "InputSink"
InputSink.Active = false
InputSink.ZIndex = -1
InputSink.BorderSizePixel = 0
InputSink.BackgroundColor3 = Color3.new(1.00, 1.00, 1.00)
InputSink.ImageTransparency = 1
InputSink.Selectable = false
InputSink.Size = UDim2.new(1.00, 0.00, 1.00, 0.00)
InputSink.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
InputSink.BackgroundTransparency = 1
InputSink.Parent = NodeList

local NodeList_1 = Instance.new("ScrollingFrame")
NodeList_1.Name = "NodeList"
NodeList_1.ScrollingDirection = Enum.ScrollingDirection.Y
NodeList_1.ZIndex = 0
NodeList_1.BorderSizePixel = 0
NodeList_1.CanvasSize = UDim2.new(0.00, 0.00, 0.00, 0.00)
NodeList_1.HorizontalScrollBarInset = Enum.ScrollBarInset.Always
NodeList_1.AnchorPoint = Vector2.new(0.50, 1.00)
NodeList_1.BackgroundColor3 = Color3.new(1.00, 1.00, 1.00)
NodeList_1.ClipsDescendants = false
NodeList_1.Size = UDim2.new(1.00, 0.00, 1.00, -36.00)
NodeList_1.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
NodeList_1.ScrollBarThickness = 6
NodeList_1.Selectable = false
NodeList_1.BackgroundTransparency = 1
NodeList_1.Position = UDim2.new(0.50, 0.00, 1.00, 0.00)
NodeList_1.Parent = NodeList

local UIListLayout_1 = Instance.new("UIListLayout")
UIListLayout_1.Parent = NodeList_1

local TitleCard = Instance.new("Frame")
TitleCard.Name = "TitleCard"
TitleCard.Size = UDim2.new(1.00, 0.00, 0.00, 36.00)
TitleCard.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
TitleCard.BorderSizePixel = 0
TitleCard.ZIndex = 2
TitleCard.BackgroundColor3 = Color3.new(0.18, 0.18, 0.36)
TitleCard.Parent = NodeList

local Container = Instance.new("Frame")
Container.Name = "Container"
Container.AnchorPoint = Vector2.new(0.50, 0.50)
Container.Size = UDim2.new(0.00, 300.00, 0.00, 0.00)
Container.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
Container.Position = UDim2.new(0.75, 0.00, 0.50, -1.00)
Container.BorderSizePixel = 0
Container.BackgroundColor3 = Color3.new(1.00, 1.00, 1.00)
Container.Parent = TitleCard
local TextLabel_5 = Instance.new("TextBox")
TextLabel_5.Name = "TextLabel"
TextLabel_5.Active = false
TextLabel_5.BorderSizePixel = 0
TextLabel_5.BackgroundColor3 = Color3.new(0.23, 0.23, 0.23)
TextLabel_5.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
TextLabel_5.AnchorPoint = Vector2.new(0.50, 0.50)
TextLabel_5.TextSize = 14
TextLabel_5.Size = UDim2.new(0.00, 130.00, 0.00, 24.00)
TextLabel_5.TextColor3 = Color3.new(1.00, 1.00, 1.00)
TextLabel_5.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
TextLabel_5.Text = ""
TextLabel_5.Selectable = false
TextLabel_5.BackgroundTransparency = 0.5
TextLabel_5.Position = UDim2.new(0.25, 18.00, 0.50, -1.00)
TextLabel_5.Parent = Container

local UICorner_4 = Instance.new("UICorner")
UICorner_4.CornerRadius = UDim.new(0.00, 4.00)
UICorner_4.Parent = TextLabel_5

local UIStroke_4 = Instance.new("UIStroke")
UIStroke_4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke_4.Color = Color3.new(0.54, 0.54, 0.58)
UIStroke_4.Parent = TextLabel_5

local UIListLayout_2 = Instance.new("UIListLayout")
UIListLayout_2.FillDirection = Enum.FillDirection.Horizontal
UIListLayout_2.HorizontalAlignment = Enum.HorizontalAlignment.Center
UIListLayout_2.HorizontalFlex = Enum.UIFlexAlignment.SpaceEvenly
UIListLayout_2.VerticalAlignment = Enum.VerticalAlignment.Center
UIListLayout_2.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout_2.Parent = Container

local TextLabel_6 = Instance.new("TextBox")
TextLabel_6.Name = "TextLabel"
TextLabel_6.Active = false
TextLabel_6.BorderSizePixel = 0
TextLabel_6.BackgroundColor3 = Color3.new(0.23, 0.23, 0.23)
TextLabel_6.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
TextLabel_6.AnchorPoint = Vector2.new(0.50, 0.50)
TextLabel_6.TextSize = 14
TextLabel_6.Size = UDim2.new(0.00, 130.00, 0.00, 24.00)
TextLabel_6.TextColor3 = Color3.new(1.00, 1.00, 1.00)
TextLabel_6.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
TextLabel_6.Text = ""
TextLabel_6.Selectable = false
TextLabel_6.BackgroundTransparency = 0.5
TextLabel_6.Position = UDim2.new(0.25, 18.00, 0.50, -1.00)
TextLabel_6.Parent = Container

local UICorner_5 = Instance.new("UICorner")
UICorner_5.CornerRadius = UDim.new(0.00, 4.00)
UICorner_5.Parent = TextLabel_6

local UIStroke_5 = Instance.new("UIStroke")
UIStroke_5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke_5.Color = Color3.new(0.54, 0.54, 0.58)
UIStroke_5.Parent = TextLabel_6

local Frame = Instance.new("Frame")
Frame.AnchorPoint = Vector2.new(0.00, 0.50)
Frame.Size = UDim2.new(1.00, 0.00, 0.00, 2.00)
Frame.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
Frame.Position = UDim2.new(0.00, 0.00, 1.00, -1.00)
Frame.BorderSizePixel = 0
Frame.BackgroundColor3 = Color3.new(0.54, 0.54, 0.58)
Frame.Parent = TitleCard

local TextLabel_7 = Instance.new("TextBox")
TextLabel_7.Name = "TextLabel"
TextLabel_7.Active = false
TextLabel_7.BorderSizePixel = 0
TextLabel_7.BackgroundColor3 = Color3.new(0.23, 0.23, 0.23)
TextLabel_7.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
TextLabel_7.AnchorPoint = Vector2.new(0.50, 0.50)
TextLabel_7.TextSize = 14
TextLabel_7.Size = UDim2.new(0.50, -36.00, 1.00, -12.00)
TextLabel_7.TextColor3 = Color3.new(1.00, 1.00, 1.00)
TextLabel_7.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
TextLabel_7.Text = ""
TextLabel_7.Selectable = false
TextLabel_7.BackgroundTransparency = 0.5
TextLabel_7.Position = UDim2.new(0.25, 18.00, 0.50, -1.00)
TextLabel_7.Parent = TitleCard

local UIStroke_6 = Instance.new("UIStroke")
UIStroke_6.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke_6.Color = Color3.new(0.54, 0.54, 0.58)
UIStroke_6.Parent = TextLabel_7

local ImageLabel = Instance.new("ImageLabel")
ImageLabel.BorderSizePixel = 0
ImageLabel.BackgroundColor3 = Color3.new(1.00, 1.00, 1.00)
ImageLabel.AnchorPoint = Vector2.new(1.00, 0.50)
ImageLabel.Image = "rbxassetid://84390045199894"
ImageLabel.Size = UDim2.new(0.00, 30.00, 0.00, 30.00)
ImageLabel.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
ImageLabel.BackgroundTransparency = 1
ImageLabel.Position = UDim2.new(0.00, -4.00, 0.50, 0.00)
ImageLabel.Parent = TextLabel_7

local UICorner_6 = Instance.new("UICorner")
UICorner_6.CornerRadius = UDim.new(0.00, 4.00)
UICorner_6.Parent = TextLabel_7

local UIStroke_7 = Instance.new("UIStroke")
UIStroke_7.Color = Color3.new(0.54, 0.54, 0.58)
UIStroke_7.Thickness = 2
UIStroke_7.Parent = NodeList

local UICorner_7 = Instance.new("UICorner")
UICorner_7.CornerRadius = UDim.new(0.00, 4.00)
UICorner_7.Parent = NodeList

local Frame_1 = Instance.new("Frame")
Frame_1.Size = UDim2.new(1.00, 0.00, 1.00, 0.00)
Frame_1.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
Frame_1.BorderSizePixel = 0
Frame_1.ZIndex = 0
Frame_1.BackgroundColor3 = Color3.new(0.22, 0.21, 0.31)
Frame_1.Parent = ScreenGui

local LoadGraph = Instance.new("ImageButton")
LoadGraph.Name = "LoadGraph"
LoadGraph.Active = false
LoadGraph.BorderSizePixel = 0
LoadGraph.BackgroundColor3 = Color3.new(0.18, 0.18, 0.36)
LoadGraph.Selectable = false
LoadGraph.AnchorPoint = Vector2.new(0.00, 1.00)
LoadGraph.Size = UDim2.new(0.00, 144.00, 0.00, 24.00)
LoadGraph.ClipsDescendants = true
LoadGraph.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
LoadGraph.Position = UDim2.new(0.00, 312.00, 1.00, -24.00)
LoadGraph.Parent = Frame_1

local UICorner_8 = Instance.new("UICorner")
UICorner_8.CornerRadius = UDim.new(0.00, 4.00)
UICorner_8.Parent = LoadGraph

local UIStroke_8 = Instance.new("UIStroke")
UIStroke_8.Color = Color3.new(0.54, 0.54, 0.58)
UIStroke_8.Thickness = 2
UIStroke_8.Parent = LoadGraph

local TextLabel_8 = Instance.new("TextLabel")
TextLabel_8.BorderSizePixel = 0
TextLabel_8.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
TextLabel_8.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
TextLabel_8.TextSize = 14
TextLabel_8.Size = UDim2.new(1.00, 0.00, 1.00, 0.00)
TextLabel_8.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
TextLabel_8.Text = "Load Spell Graph"
TextLabel_8.TextColor3 = Color3.new(1.00, 1.00, 1.00)
TextLabel_8.BackgroundTransparency = 1
TextLabel_8.Position = UDim2.new(0.00, 0.00, 0.00, -1.00)
TextLabel_8.Parent = LoadGraph

local ImageLabel_1 = Instance.new("ImageLabel")
ImageLabel_1.ZIndex = 0
ImageLabel_1.BorderSizePixel = 0
ImageLabel_1.ScaleType = Enum.ScaleType.Tile
ImageLabel_1.BackgroundColor3 = Color3.new(1.00, 1.00, 1.00)
ImageLabel_1.ImageTransparency = 0.949999988079071
ImageLabel_1.Image = "rbxassetid://6372755229"
ImageLabel_1.TileSize = UDim2.new(0.00, 192.00, 0.00, 192.00)
ImageLabel_1.Size = UDim2.new(1.00, 0.00, 1.00, 0.00)
ImageLabel_1.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
ImageLabel_1.BackgroundTransparency = 1
ImageLabel_1.Parent = Frame_1

local UIScale = Instance.new("UIScale")
UIScale.Parent = ImageLabel_1

local SaveGraph = Instance.new("ImageButton")
SaveGraph.Name = "SaveGraph"
SaveGraph.Active = false
SaveGraph.BorderSizePixel = 0
SaveGraph.BackgroundColor3 = Color3.new(0.18, 0.18, 0.36)
SaveGraph.Selectable = false
SaveGraph.AnchorPoint = Vector2.new(0.00, 1.00)
SaveGraph.Size = UDim2.new(0.00, 144.00, 0.00, 24.00)
SaveGraph.ClipsDescendants = true
SaveGraph.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
SaveGraph.Position = UDim2.new(0.00, 144.00, 1.00, -24.00)
SaveGraph.Parent = Frame_1

local UIStroke_9 = Instance.new("UIStroke")
UIStroke_9.Color = Color3.new(0.54, 0.54, 0.58)
UIStroke_9.Thickness = 2
UIStroke_9.Parent = SaveGraph

local TextLabel_9 = Instance.new("TextLabel")
TextLabel_9.BorderSizePixel = 0
TextLabel_9.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
TextLabel_9.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
TextLabel_9.TextSize = 14
TextLabel_9.Size = UDim2.new(1.00, 0.00, 1.00, 0.00)
TextLabel_9.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
TextLabel_9.Text = "Save Spell Graph"
TextLabel_9.TextColor3 = Color3.new(1.00, 1.00, 1.00)
TextLabel_9.BackgroundTransparency = 1
TextLabel_9.Position = UDim2.new(0.00, 0.00, 0.00, -1.00)
TextLabel_9.Parent = SaveGraph

local UICorner_9 = Instance.new("UICorner")
UICorner_9.CornerRadius = UDim.new(0.00, 4.00)
UICorner_9.Parent = SaveGraph

local NewNode = Instance.new("ImageButton")
NewNode.Name = "NewNode"
NewNode.Active = false
NewNode.BorderSizePixel = 0
NewNode.BackgroundColor3 = Color3.new(0.18, 0.18, 0.36)
NewNode.Selectable = false
NewNode.AnchorPoint = Vector2.new(0.00, 1.00)
NewNode.Size = UDim2.new(0.00, 96.00, 0.00, 24.00)
NewNode.ClipsDescendants = true
NewNode.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
NewNode.Position = UDim2.new(0.00, 24.00, 1.00, -24.00)
NewNode.Parent = Frame_1

local UIStroke_10 = Instance.new("UIStroke")
UIStroke_10.Color = Color3.new(0.54, 0.54, 0.58)
UIStroke_10.Thickness = 2
UIStroke_10.Parent = NewNode

local UICorner_10 = Instance.new("UICorner")
UICorner_10.CornerRadius = UDim.new(0.00, 4.00)
UICorner_10.Parent = NewNode

local TextLabel_10 = Instance.new("TextLabel")
TextLabel_10.BorderSizePixel = 0
TextLabel_10.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
TextLabel_10.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
TextLabel_10.TextSize = 14
TextLabel_10.Size = UDim2.new(1.00, 0.00, 1.00, 0.00)
TextLabel_10.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
TextLabel_10.Text = "New Node"
TextLabel_10.TextColor3 = Color3.new(1.00, 1.00, 1.00)
TextLabel_10.BackgroundTransparency = 1
TextLabel_10.Position = UDim2.new(0.00, 0.00, 0.00, -1.00)
TextLabel_10.Parent = NewNode

local Viewport = Instance.new("ViewportFrame")
Viewport.Name = "Viewport"
Viewport.ZIndex = 2
Viewport.BorderSizePixel = 0
Viewport.BackgroundColor3 = Color3.new(0.13, 0.13, 0.13)
Viewport.LightColor = Color3.new(1.00, 1.00, 1.00)
Viewport.AnchorPoint = Vector2.new(1.00, 0.50)
Viewport.Size = UDim2.new(0.50, 0.00, 1.00, 0.00)
Viewport.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
Viewport.Ambient = Color3.new(0.37, 0.37, 0.37)
Viewport.Position = UDim2.new(1.00, 0.00, 0.50, 0.00)
Viewport.Parent = ScreenGui

local Container_1 = Instance.new("Frame")
Container_1.Name = "Container"
Container_1.ClipsDescendants = true
Container_1.Size = UDim2.new(1.00, 0.00, 1.00, 0.00)
Container_1.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
Container_1.BorderSizePixel = 0
Container_1.BackgroundTransparency = 1
Container_1.BackgroundColor3 = Color3.new(1.00, 1.00, 1.00)
Container_1.Parent = Viewport

local Execute = Instance.new("ImageButton")
Execute.Name = "Execute"
Execute.Active = false
Execute.BorderSizePixel = 0
Execute.BackgroundColor3 = Color3.new(0.18, 0.18, 0.36)
Execute.Selectable = false
Execute.AnchorPoint = Vector2.new(1.00, 0.00)
Execute.Size = UDim2.new(0.00, 120.00, 0.00, 24.00)
Execute.ClipsDescendants = true
Execute.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
Execute.Position = UDim2.new(1.00, -220.00, 0.00, 24.00)
Execute.Parent = Container_1

local UICorner_11 = Instance.new("UICorner")
UICorner_11.CornerRadius = UDim.new(0.00, 4.00)
UICorner_11.Parent = Execute

local TextLabel_11 = Instance.new("TextLabel")
TextLabel_11.BorderSizePixel = 0
TextLabel_11.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
TextLabel_11.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
TextLabel_11.TextSize = 14
TextLabel_11.Size = UDim2.new(1.00, 0.00, 1.00, 0.00)
TextLabel_11.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
TextLabel_11.Text = "Execute Spell"
TextLabel_11.TextColor3 = Color3.new(1.00, 1.00, 1.00)
TextLabel_11.BackgroundTransparency = 1
TextLabel_11.Position = UDim2.new(0.00, 0.00, 0.00, -1.00)
TextLabel_11.Parent = Execute

local UIStroke_11 = Instance.new("UIStroke")
UIStroke_11.Color = Color3.new(0.54, 0.54, 0.58)
UIStroke_11.Thickness = 2
UIStroke_11.Parent = Execute

local ChangeFrame = Instance.new("ImageButton")
ChangeFrame.Name = "ChangeFrame"
ChangeFrame.Active = false
ChangeFrame.BorderSizePixel = 0
ChangeFrame.BackgroundColor3 = Color3.new(0.18, 0.18, 0.36)
ChangeFrame.Selectable = false
ChangeFrame.AnchorPoint = Vector2.new(1.00, 0.00)
ChangeFrame.Size = UDim2.new(0.00, 168.00, 0.00, 24.00)
ChangeFrame.ClipsDescendants = true
ChangeFrame.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
ChangeFrame.Position = UDim2.new(1.00, -24.00, 0.00, 24.00)
ChangeFrame.Parent = Container_1

local UIStroke_12 = Instance.new("UIStroke")
UIStroke_12.Color = Color3.new(0.54, 0.54, 0.58)
UIStroke_12.Thickness = 2
UIStroke_12.Parent = ChangeFrame

local TextLabel_12 = Instance.new("TextLabel")
TextLabel_12.BorderSizePixel = 0
TextLabel_12.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
TextLabel_12.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
TextLabel_12.TextSize = 14
TextLabel_12.Size = UDim2.new(1.00, 0.00, 1.00, 0.00)
TextLabel_12.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
TextLabel_12.Text = "Test Frame: Default"
TextLabel_12.TextColor3 = Color3.new(1.00, 1.00, 1.00)
TextLabel_12.BackgroundTransparency = 1
TextLabel_12.Position = UDim2.new(0.00, 0.00, 0.00, -1.00)
TextLabel_12.Parent = ChangeFrame

local UICorner_12 = Instance.new("UICorner")
UICorner_12.CornerRadius = UDim.new(0.00, 4.00)
UICorner_12.Parent = ChangeFrame

local WorldModel = Instance.new("WorldModel")
WorldModel.Parent = Viewport

local Spell = Instance.new("Folder")
Spell.Name = "Spell"
Spell.Parent = WorldModel

local Caster = Instance.new("Model")
Caster.Name = "Caster"
Caster.Parent = WorldModel

local Right_Arm = Instance.new("Part")
Right_Arm.Name = "Right Arm"
Right_Arm.Color = Color3.new(0.50, 0.50, 0.50)
Right_Arm.Size = Vector3.new(1.00, 2.00, 1.00)
Right_Arm.CanCollide = false
Right_Arm.BrickColor = BrickColor.new("Sand green")
Right_Arm.Position = Vector3.new(1.50, 3.00, 0.00)
Right_Arm.CFrame = CFrame.new(1.50, 3.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
Right_Arm.Parent = Caster

local RightShoulderAttachment = Instance.new("Attachment")
RightShoulderAttachment.Name = "RightShoulderAttachment"
RightShoulderAttachment.CFrame = CFrame.new(0.00, 1.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
RightShoulderAttachment.Position = Vector3.new(0.00, 1.00, 0.00)
RightShoulderAttachment.WorldCFrame = CFrame.new(1.50, 4.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
RightShoulderAttachment.WorldPosition = Vector3.new(1.50, 4.00, 0.00)
RightShoulderAttachment.Parent = Right_Arm

local RightGripAttachment = Instance.new("Attachment")
RightGripAttachment.Name = "RightGripAttachment"
RightGripAttachment.CFrame = CFrame.new(0.00, -1.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
RightGripAttachment.Position = Vector3.new(0.00, -1.00, 0.00)
RightGripAttachment.WorldCFrame = CFrame.new(1.50, 2.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
RightGripAttachment.WorldPosition = Vector3.new(1.50, 2.00, 0.00)
RightGripAttachment.Parent = Right_Arm

local Animate = Instance.new("LocalScript")
Animate.Name = "Animate"
Animate.Parent = Caster
local walk = Instance.new("StringValue")
walk.Name = "walk"
walk.Parent = Animate

local WalkAnim = Instance.new("Animation")
WalkAnim.Name = "WalkAnim"
WalkAnim.AnimationId = "http://www.roblox.com/asset/?id=180426354"
WalkAnim.Parent = walk

local sit = Instance.new("StringValue")
sit.Name = "sit"
sit.Parent = Animate

local SitAnim = Instance.new("Animation")
SitAnim.Name = "SitAnim"
SitAnim.AnimationId = "http://www.roblox.com/asset/?id=178130996"
SitAnim.Parent = sit

local toolnone = Instance.new("StringValue")
toolnone.Name = "toolnone"
toolnone.Parent = Animate

local ToolNoneAnim = Instance.new("Animation")
ToolNoneAnim.Name = "ToolNoneAnim"
ToolNoneAnim.AnimationId = "http://www.roblox.com/asset/?id=182393478"
ToolNoneAnim.Parent = toolnone

local run = Instance.new("StringValue")
run.Name = "run"
run.Parent = Animate

local RunAnim = Instance.new("Animation")
RunAnim.Name = "RunAnim"
RunAnim.AnimationId = "http://www.roblox.com/asset/?id=180426354"
RunAnim.Parent = run

local ScaleDampeningPercent = Instance.new("NumberValue")
ScaleDampeningPercent.Name = "ScaleDampeningPercent"
ScaleDampeningPercent.Value = 1
ScaleDampeningPercent.Parent = Animate

local fall = Instance.new("StringValue")
fall.Name = "fall"
fall.Parent = Animate

local FallAnim = Instance.new("Animation")
FallAnim.Name = "FallAnim"
FallAnim.AnimationId = "http://www.roblox.com/asset/?id=180436148"
FallAnim.Parent = fall

local PlayEmote = Instance.new("BindableFunction")
PlayEmote.Name = "PlayEmote"
PlayEmote.Parent = Animate

local jump = Instance.new("StringValue")
jump.Name = "jump"
jump.Parent = Animate

local JumpAnim = Instance.new("Animation")
JumpAnim.Name = "JumpAnim"
JumpAnim.AnimationId = "http://www.roblox.com/asset/?id=125750702"
JumpAnim.Parent = jump

local climb = Instance.new("StringValue")
climb.Name = "climb"
climb.Parent = Animate

local ClimbAnim = Instance.new("Animation")
ClimbAnim.Name = "ClimbAnim"
ClimbAnim.AnimationId = "http://www.roblox.com/asset/?id=180436334"
ClimbAnim.Parent = climb

local idle = Instance.new("StringValue")
idle.Name = "idle"
idle.Parent = Animate

local Animation2 = Instance.new("Animation")
Animation2.Name = "Animation2"
Animation2.AnimationId = "http://www.roblox.com/asset/?id=180435792"
Animation2.Parent = idle

local Weight = Instance.new("NumberValue")
Weight.Name = "Weight"
Weight.Value = 1
Weight.Parent = Animation2

local Animation1 = Instance.new("Animation")
Animation1.Name = "Animation1"
Animation1.AnimationId = "http://www.roblox.com/asset/?id=180435571"
Animation1.Parent = idle

local Weight_1 = Instance.new("NumberValue")
Weight_1.Name = "Weight"
Weight_1.Value = 9
Weight_1.Parent = Animation1

local Right_Leg = Instance.new("Part")
Right_Leg.Name = "Right Leg"
Right_Leg.Color = Color3.new(0.50, 0.50, 0.50)
Right_Leg.Size = Vector3.new(1.00, 2.00, 1.00)
Right_Leg.BottomSurface = Enum.SurfaceType.Smooth
Right_Leg.CanCollide = false
Right_Leg.BrickColor = BrickColor.new("Sand green")
Right_Leg.Position = Vector3.new(0.50, 1.00, 0.00)
Right_Leg.CFrame = CFrame.new(0.50, 1.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
Right_Leg.Parent = Caster

local RightFootAttachment = Instance.new("Attachment")
RightFootAttachment.Name = "RightFootAttachment"
RightFootAttachment.CFrame = CFrame.new(0.00, -1.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
RightFootAttachment.Position = Vector3.new(0.00, -1.00, 0.00)
RightFootAttachment.WorldCFrame = CFrame.new(0.50, 0.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
RightFootAttachment.WorldPosition = Vector3.new(0.50, 0.00, 0.00)
RightFootAttachment.Parent = Right_Leg

local Humanoid = Instance.new("Humanoid")
Humanoid.Parent = Caster

local Animator = Instance.new("Animator")
Animator.Parent = Humanoid

local HumanoidDescription = Instance.new("HumanoidDescription")
HumanoidDescription.ProportionScale = 0
HumanoidDescription.RightArmColor = Color3.new(0.50, 0.50, 0.50)
HumanoidDescription.TorsoColor = Color3.new(0.50, 0.50, 0.50)
HumanoidDescription.RightLegColor = Color3.new(0.50, 0.50, 0.50)
HumanoidDescription.LeftLegColor = Color3.new(0.50, 0.50, 0.50)
HumanoidDescription.BodyTypeScale = 0
HumanoidDescription.LeftArmColor = Color3.new(0.50, 0.50, 0.50)
HumanoidDescription.HeadColor = Color3.new(0.50, 0.50, 0.50)
HumanoidDescription.Parent = Humanoid

local BodyPartDescription = Instance.new("BodyPartDescription")
BodyPartDescription.Color = Color3.new(0.50, 0.50, 0.50)
BodyPartDescription.BodyPart = Enum.BodyPart.LeftLeg
BodyPartDescription.Parent = HumanoidDescription

local BodyPartDescription_1 = Instance.new("BodyPartDescription")
BodyPartDescription_1.Color = Color3.new(0.50, 0.50, 0.50)
BodyPartDescription_1.BodyPart = Enum.BodyPart.RightArm
BodyPartDescription_1.Parent = HumanoidDescription

local BodyPartDescription_2 = Instance.new("BodyPartDescription")
BodyPartDescription_2.Color = Color3.new(0.50, 0.50, 0.50)
BodyPartDescription_2.BodyPart = Enum.BodyPart.LeftArm
BodyPartDescription_2.Parent = HumanoidDescription

local BodyPartDescription_3 = Instance.new("BodyPartDescription")
BodyPartDescription_3.Color = Color3.new(0.50, 0.50, 0.50)
BodyPartDescription_3.Parent = HumanoidDescription

local BodyPartDescription_4 = Instance.new("BodyPartDescription")
BodyPartDescription_4.Color = Color3.new(0.50, 0.50, 0.50)
BodyPartDescription_4.BodyPart = Enum.BodyPart.RightLeg
BodyPartDescription_4.Parent = HumanoidDescription

local BodyPartDescription_5 = Instance.new("BodyPartDescription")
BodyPartDescription_5.Color = Color3.new(0.50, 0.50, 0.50)
BodyPartDescription_5.BodyPart = Enum.BodyPart.Torso
BodyPartDescription_5.Parent = HumanoidDescription

local HumanoidRootPart = Instance.new("Part")
HumanoidRootPart.Name = "HumanoidRootPart"
HumanoidRootPart.TopSurface = Enum.SurfaceType.Smooth
HumanoidRootPart.Size = Vector3.new(2.00, 2.00, 1.00)
HumanoidRootPart.BottomSurface = Enum.SurfaceType.Smooth
HumanoidRootPart.CanCollide = false
HumanoidRootPart.Transparency = 1
HumanoidRootPart.BrickColor = BrickColor.new("Medium stone grey")
HumanoidRootPart.Position = Vector3.new(0.00, 3.00, 0.00)
HumanoidRootPart.CFrame = CFrame.new(0.00, 3.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
HumanoidRootPart.Parent = Caster

local RootAttachment = Instance.new("Attachment")
RootAttachment.Name = "RootAttachment"
RootAttachment.WorldCFrame = CFrame.new(0.00, 3.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
RootAttachment.WorldPosition = Vector3.new(0.00, 3.00, 0.00)
RootAttachment.Parent = HumanoidRootPart

local RootJoint = Instance.new("Motor6D")
RootJoint.Name = "RootJoint"
RootJoint.MaxVelocity = 0.10000000149011612
RootJoint.C1 = CFrame.new(0.00, 0.00, 0.00) * CFrame.Angles(-0.00, -1.00, 0.00)
RootJoint.C0 = CFrame.new(0.00, 0.00, 0.00) * CFrame.Angles(-0.00, -1.00, 0.00)
RootJoint.Part0 = HumanoidRootPart
RootJoint.Parent = HumanoidRootPart

local Torso = Instance.new("Part")
Torso.Name = "Torso"
Torso.Color = Color3.new(0.50, 0.50, 0.50)
Torso.RightSurface = Enum.SurfaceType.Weld
Torso.Size = Vector3.new(2.00, 2.00, 1.00)
Torso.LeftSurface = Enum.SurfaceType.Weld
Torso.BrickColor = BrickColor.new("Sand green")
Torso.Position = Vector3.new(0.00, 3.00, 0.00)
Torso.CFrame = CFrame.new(0.00, 3.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
Torso.Parent = Caster
RootJoint.Part1 = Torso

local roblox = Instance.new("Decal")
roblox.Name = "roblox"
roblox.Parent = Torso

local Right_Hip = Instance.new("Motor6D")
Right_Hip.Name = "Right Hip"
Right_Hip.MaxVelocity = 0.10000000149011612
Right_Hip.C1 = CFrame.new(0.50, 1.00, 0.00) * CFrame.Angles(-1.00, 0.00, -0.00)
Right_Hip.C0 = CFrame.new(1.00, -1.00, 0.00) * CFrame.Angles(-1.00, 0.00, -0.00)
Right_Hip.Part1 = Right_Leg
Right_Hip.Part0 = Torso
Right_Hip.Parent = Torso

local BodyBackAttachment = Instance.new("Attachment")
BodyBackAttachment.Name = "BodyBackAttachment"
BodyBackAttachment.CFrame = CFrame.new(0.00, 0.00, 0.50) * CFrame.Angles(-0.00, -0.00, -1.00)
BodyBackAttachment.Position = Vector3.new(0.00, 0.00, 0.50)
BodyBackAttachment.WorldCFrame = CFrame.new(0.00, 3.00, 0.50) * CFrame.Angles(-0.00, -0.00, -1.00)
BodyBackAttachment.WorldPosition = Vector3.new(0.00, 3.00, 0.50)
BodyBackAttachment.Parent = Torso

local BodyFrontAttachment = Instance.new("Attachment")
BodyFrontAttachment.Name = "BodyFrontAttachment"
BodyFrontAttachment.CFrame = CFrame.new(0.00, 0.00, -0.50) * CFrame.Angles(-0.00, -0.00, -1.00)
BodyFrontAttachment.Position = Vector3.new(0.00, 0.00, -0.50)
BodyFrontAttachment.WorldCFrame = CFrame.new(0.00, 3.00, -0.50) * CFrame.Angles(-0.00, -0.00, -1.00)
BodyFrontAttachment.WorldPosition = Vector3.new(0.00, 3.00, -0.50)
BodyFrontAttachment.Parent = Torso

local RightCollarAttachment = Instance.new("Attachment")
RightCollarAttachment.Name = "RightCollarAttachment"
RightCollarAttachment.CFrame = CFrame.new(1.00, 1.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
RightCollarAttachment.Position = Vector3.new(1.00, 1.00, 0.00)
RightCollarAttachment.WorldCFrame = CFrame.new(1.00, 4.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
RightCollarAttachment.WorldPosition = Vector3.new(1.00, 4.00, 0.00)
RightCollarAttachment.Parent = Torso

local WaistBackAttachment = Instance.new("Attachment")
WaistBackAttachment.Name = "WaistBackAttachment"
WaistBackAttachment.CFrame = CFrame.new(0.00, -1.00, 0.50) * CFrame.Angles(-0.00, -0.00, -1.00)
WaistBackAttachment.Position = Vector3.new(0.00, -1.00, 0.50)
WaistBackAttachment.WorldCFrame = CFrame.new(0.00, 2.00, 0.50) * CFrame.Angles(-0.00, -0.00, -1.00)
WaistBackAttachment.WorldPosition = Vector3.new(0.00, 2.00, 0.50)
WaistBackAttachment.Parent = Torso

local Left_Shoulder = Instance.new("Motor6D")
Left_Shoulder.Name = "Left Shoulder"
Left_Shoulder.MaxVelocity = 0.10000000149011612
Left_Shoulder.C1 = CFrame.new(0.50, 0.50, 0.00) * CFrame.Angles(1.00, -0.00, -0.00)
Left_Shoulder.C0 = CFrame.new(-1.00, 0.50, 0.00) * CFrame.Angles(1.00, -0.00, -0.00)
Left_Shoulder.Part0 = Torso
Left_Shoulder.Parent = Torso

local Left_Hip = Instance.new("Motor6D")
Left_Hip.Name = "Left Hip"
Left_Hip.MaxVelocity = 0.10000000149011612
Left_Hip.C1 = CFrame.new(-0.50, 1.00, 0.00) * CFrame.Angles(1.00, -0.00, -0.00)
Left_Hip.C0 = CFrame.new(-1.00, -1.00, 0.00) * CFrame.Angles(1.00, -0.00, -0.00)
Left_Hip.Part0 = Torso
Left_Hip.Parent = Torso

local Right_Shoulder = Instance.new("Motor6D")
Right_Shoulder.Name = "Right Shoulder"
Right_Shoulder.MaxVelocity = 0.10000000149011612
Right_Shoulder.C1 = CFrame.new(-0.50, 0.50, 0.00) * CFrame.Angles(-1.00, 0.00, -0.00)
Right_Shoulder.C0 = CFrame.new(1.00, 0.50, 0.00) * CFrame.Angles(-1.00, 0.00, -0.00)
Right_Shoulder.Part1 = Right_Arm
Right_Shoulder.Part0 = Torso
Right_Shoulder.Parent = Torso

local LeftCollarAttachment = Instance.new("Attachment")
LeftCollarAttachment.Name = "LeftCollarAttachment"
LeftCollarAttachment.CFrame = CFrame.new(-1.00, 1.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
LeftCollarAttachment.Position = Vector3.new(-1.00, 1.00, 0.00)
LeftCollarAttachment.WorldCFrame = CFrame.new(-1.00, 4.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
LeftCollarAttachment.WorldPosition = Vector3.new(-1.00, 4.00, 0.00)
LeftCollarAttachment.Parent = Torso

local WaistCenterAttachment = Instance.new("Attachment")
WaistCenterAttachment.Name = "WaistCenterAttachment"
WaistCenterAttachment.CFrame = CFrame.new(0.00, -1.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
WaistCenterAttachment.Position = Vector3.new(0.00, -1.00, 0.00)
WaistCenterAttachment.WorldCFrame = CFrame.new(0.00, 2.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
WaistCenterAttachment.WorldPosition = Vector3.new(0.00, 2.00, 0.00)
WaistCenterAttachment.Parent = Torso

local WaistFrontAttachment = Instance.new("Attachment")
WaistFrontAttachment.Name = "WaistFrontAttachment"
WaistFrontAttachment.CFrame = CFrame.new(0.00, -1.00, -0.50) * CFrame.Angles(-0.00, -0.00, -1.00)
WaistFrontAttachment.Position = Vector3.new(0.00, -1.00, -0.50)
WaistFrontAttachment.WorldCFrame = CFrame.new(0.00, 2.00, -0.50) * CFrame.Angles(-0.00, -0.00, -1.00)
WaistFrontAttachment.WorldPosition = Vector3.new(0.00, 2.00, -0.50)
WaistFrontAttachment.Parent = Torso

local Neck = Instance.new("Motor6D")
Neck.Name = "Neck"
Neck.MaxVelocity = 0.10000000149011612
Neck.C1 = CFrame.new(0.00, -0.50, 0.00) * CFrame.Angles(-0.00, -1.00, 0.00)
Neck.C0 = CFrame.new(0.00, 1.00, 0.00) * CFrame.Angles(-0.00, -1.00, 0.00)
Neck.Part0 = Torso
Neck.Parent = Torso

local NeckAttachment = Instance.new("Attachment")
NeckAttachment.Name = "NeckAttachment"
NeckAttachment.CFrame = CFrame.new(0.00, 1.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
NeckAttachment.Position = Vector3.new(0.00, 1.00, 0.00)
NeckAttachment.WorldCFrame = CFrame.new(0.00, 4.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
NeckAttachment.WorldPosition = Vector3.new(0.00, 4.00, 0.00)
NeckAttachment.Parent = Torso

local Left_Arm = Instance.new("Part")
Left_Arm.Name = "Left Arm"
Left_Arm.Color = Color3.new(0.50, 0.50, 0.50)
Left_Arm.Size = Vector3.new(1.00, 2.00, 1.00)
Left_Arm.CanCollide = false
Left_Arm.BrickColor = BrickColor.new("Sand green")
Left_Arm.Position = Vector3.new(-1.50, 3.00, 0.00)
Left_Arm.CFrame = CFrame.new(-1.50, 3.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
Left_Arm.Parent = Caster

local LeftGripAttachment = Instance.new("Attachment")
LeftGripAttachment.Name = "LeftGripAttachment"
LeftGripAttachment.CFrame = CFrame.new(0.00, -1.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
LeftGripAttachment.Position = Vector3.new(0.00, -1.00, 0.00)
LeftGripAttachment.WorldCFrame = CFrame.new(-1.50, 2.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
LeftGripAttachment.WorldPosition = Vector3.new(-1.50, 2.00, 0.00)
LeftGripAttachment.Parent = Left_Arm

local LeftShoulderAttachment = Instance.new("Attachment")
LeftShoulderAttachment.Name = "LeftShoulderAttachment"
LeftShoulderAttachment.CFrame = CFrame.new(0.00, 1.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
LeftShoulderAttachment.Position = Vector3.new(0.00, 1.00, 0.00)
LeftShoulderAttachment.WorldCFrame = CFrame.new(-1.50, 4.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
LeftShoulderAttachment.WorldPosition = Vector3.new(-1.50, 4.00, 0.00)
LeftShoulderAttachment.Parent = Left_Arm
Left_Shoulder.Part1 = Left_Arm

local Head = Instance.new("Part")
Head.Name = "Head"
Head.TopSurface = Enum.SurfaceType.Smooth
Head.Color = Color3.new(0.50, 0.50, 0.50)
Head.PivotOffset = CFrame.new(0.00, -4.50, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
Head.Size = Vector3.new(2.00, 1.00, 1.00)
Head.BrickColor = BrickColor.new("Sand green")
Head.Position = Vector3.new(0.00, 4.50, 0.00)
Head.CFrame = CFrame.new(0.00, 4.50, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
Head.Parent = Caster
Caster.PrimaryPart = Head

local face = Instance.new("Decal")
face.Name = "face"
face.Texture = "rbxasset://textures/face.png"
face.Parent = Head

local Mesh = Instance.new("SpecialMesh")
Mesh.Name = "Mesh"
Mesh.Scale = Vector3.new(1.25, 1.25, 1.25)
Mesh.Parent = Head

local FaceCenterAttachment = Instance.new("Attachment")
FaceCenterAttachment.Name = "FaceCenterAttachment"
FaceCenterAttachment.WorldCFrame = CFrame.new(0.00, 4.50, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
FaceCenterAttachment.WorldPosition = Vector3.new(0.00, 4.50, 0.00)
FaceCenterAttachment.Parent = Head

local HatAttachment = Instance.new("Attachment")
HatAttachment.Name = "HatAttachment"
HatAttachment.CFrame = CFrame.new(0.00, 0.60, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
HatAttachment.Position = Vector3.new(0.00, 0.60, 0.00)
HatAttachment.WorldCFrame = CFrame.new(0.00, 5.10, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
HatAttachment.WorldPosition = Vector3.new(0.00, 5.10, 0.00)
HatAttachment.Parent = Head
local FaceFrontAttachment = Instance.new("Attachment")
FaceFrontAttachment.Name = "FaceFrontAttachment"
FaceFrontAttachment.CFrame = CFrame.new(0.00, 0.00, -0.60) * CFrame.Angles(-0.00, -0.00, -1.00)
FaceFrontAttachment.Position = Vector3.new(0.00, 0.00, -0.60)
FaceFrontAttachment.WorldCFrame = CFrame.new(0.00, 4.50, -0.60) * CFrame.Angles(-0.00, -0.00, -1.00)
FaceFrontAttachment.WorldPosition = Vector3.new(0.00, 4.50, -0.60)
FaceFrontAttachment.Parent = Head

local HairAttachment = Instance.new("Attachment")
HairAttachment.Name = "HairAttachment"
HairAttachment.CFrame = CFrame.new(0.00, 0.60, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
HairAttachment.Position = Vector3.new(0.00, 0.60, 0.00)
HairAttachment.WorldCFrame = CFrame.new(0.00, 5.10, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
HairAttachment.WorldPosition = Vector3.new(0.00, 5.10, 0.00)
HairAttachment.Parent = Head
Neck.Part1 = Head

local Left_Leg = Instance.new("Part")
Left_Leg.Name = "Left Leg"
Left_Leg.Color = Color3.new(0.50, 0.50, 0.50)
Left_Leg.Size = Vector3.new(1.00, 2.00, 1.00)
Left_Leg.BottomSurface = Enum.SurfaceType.Smooth
Left_Leg.CanCollide = false
Left_Leg.BrickColor = BrickColor.new("Sand green")
Left_Leg.Position = Vector3.new(-0.50, 1.00, 0.00)
Left_Leg.CFrame = CFrame.new(-0.50, 1.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
Left_Leg.Parent = Caster

local LeftFootAttachment = Instance.new("Attachment")
LeftFootAttachment.Name = "LeftFootAttachment"
LeftFootAttachment.CFrame = CFrame.new(0.00, -1.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
LeftFootAttachment.Position = Vector3.new(0.00, -1.00, 0.00)
LeftFootAttachment.WorldCFrame = CFrame.new(-0.50, 0.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
LeftFootAttachment.WorldPosition = Vector3.new(-0.50, 0.00, 0.00)
LeftFootAttachment.Parent = Left_Leg
Left_Hip.Part1 = Left_Leg

local Body_Colors = Instance.new("BodyColors")
Body_Colors.Name = "Body Colors"
Body_Colors.LeftArmColor3 = Color3.new(0.50, 0.50, 0.50)
Body_Colors.RightLegColor = BrickColor.new("Silver flip/flop")
Body_Colors.LeftLegColor = BrickColor.new("Silver flip/flop")
Body_Colors.HeadColor3 = Color3.new(0.50, 0.50, 0.50)
Body_Colors.HeadColor = BrickColor.new("Silver flip/flop")
Body_Colors.TorsoColor = BrickColor.new("Silver flip/flop")
Body_Colors.LeftArmColor = BrickColor.new("Silver flip/flop")
Body_Colors.LeftLegColor3 = Color3.new(0.50, 0.50, 0.50)
Body_Colors.RightArmColor3 = Color3.new(0.50, 0.50, 0.50)
Body_Colors.RightLegColor3 = Color3.new(0.50, 0.50, 0.50)
Body_Colors.RightArmColor = BrickColor.new("Silver flip/flop")
Body_Colors.TorsoColor3 = Color3.new(0.50, 0.50, 0.50)
Body_Colors.Parent = Caster

local Enemies = Instance.new("Folder")
Enemies.Name = "Enemies"
Enemies.Parent = WorldModel

local World = Instance.new("Folder")
World.Name = "World"
World.Parent = WorldModel

local Fog = Instance.new("Model")
Fog.Name = "Fog"
Fog.Parent = World

local Fog20 = Instance.new("MeshPart")
Fog20.Name = "Fog20"
Fog20.RenderFidelity = Enum.RenderFidelity.Automatic
Fog20.MeshId = "rbxassetid://11067917371"
Fog20.Transparency = 0.10833333432674408
Fog20.Color = Color3.new(0.07, 0.07, 0.07)
Fog20.CollisionFidelity = Enum.CollisionFidelity.Default
Fog20.Material = Enum.Material.SmoothPlastic
Fog20.Size = Vector3.new(435.00, 435.00, 435.00)
Fog20.BrickColor = BrickColor.new("Really black")
Fog20.Parent = Fog

local Fog17 = Instance.new("MeshPart")
Fog17.Name = "Fog17"
Fog17.RenderFidelity = Enum.RenderFidelity.Automatic
Fog17.MeshId = "rbxassetid://11067917371"
Fog17.Transparency = 0.23333333432674408
Fog17.Color = Color3.new(0.07, 0.07, 0.07)
Fog17.CollisionFidelity = Enum.CollisionFidelity.Default
Fog17.Material = Enum.Material.SmoothPlastic
Fog17.Size = Vector3.new(390.00, 390.00, 390.00)
Fog17.BrickColor = BrickColor.new("Really black")
Fog17.Parent = Fog

local Fog2 = Instance.new("MeshPart")
Fog2.Name = "Fog2"
Fog2.RenderFidelity = Enum.RenderFidelity.Automatic
Fog2.MeshId = "rbxassetid://11067917371"
Fog2.Transparency = 0.8583333492279053
Fog2.Color = Color3.new(0.07, 0.07, 0.07)
Fog2.CollisionFidelity = Enum.CollisionFidelity.Default
Fog2.Material = Enum.Material.SmoothPlastic
Fog2.Size = Vector3.new(165.00, 165.00, 165.00)
Fog2.BrickColor = BrickColor.new("Really black")
Fog2.Parent = Fog

local Fog11 = Instance.new("MeshPart")
Fog11.Name = "Fog11"
Fog11.RenderFidelity = Enum.RenderFidelity.Automatic
Fog11.MeshId = "rbxassetid://11067917371"
Fog11.Transparency = 0.4833333194255829
Fog11.Color = Color3.new(0.07, 0.07, 0.07)
Fog11.CollisionFidelity = Enum.CollisionFidelity.Default
Fog11.Material = Enum.Material.SmoothPlastic
Fog11.Size = Vector3.new(300.00, 300.00, 300.00)
Fog11.BrickColor = BrickColor.new("Really black")
Fog11.Parent = Fog

local Fog7 = Instance.new("MeshPart")
Fog7.Name = "Fog7"
Fog7.RenderFidelity = Enum.RenderFidelity.Automatic
Fog7.MeshId = "rbxassetid://11067917371"
Fog7.Transparency = 0.6499999761581421
Fog7.Color = Color3.new(0.07, 0.07, 0.07)
Fog7.CollisionFidelity = Enum.CollisionFidelity.Default
Fog7.Material = Enum.Material.SmoothPlastic
Fog7.Size = Vector3.new(240.00, 240.00, 240.00)
Fog7.BrickColor = BrickColor.new("Really black")
Fog7.Parent = Fog

local Fog16 = Instance.new("MeshPart")
Fog16.Name = "Fog16"
Fog16.RenderFidelity = Enum.RenderFidelity.Automatic
Fog16.MeshId = "rbxassetid://11067917371"
Fog16.Transparency = 0.2750000059604645
Fog16.Color = Color3.new(0.07, 0.07, 0.07)
Fog16.CollisionFidelity = Enum.CollisionFidelity.Default
Fog16.Material = Enum.Material.SmoothPlastic
Fog16.Size = Vector3.new(375.00, 375.00, 375.00)
Fog16.BrickColor = BrickColor.new("Really black")
Fog16.Parent = Fog

local Fog6 = Instance.new("MeshPart")
Fog6.Name = "Fog6"
Fog6.RenderFidelity = Enum.RenderFidelity.Automatic
Fog6.MeshId = "rbxassetid://11067917371"
Fog6.Transparency = 0.6916666626930237
Fog6.Color = Color3.new(0.07, 0.07, 0.07)
Fog6.CollisionFidelity = Enum.CollisionFidelity.Default
Fog6.Material = Enum.Material.SmoothPlastic
Fog6.Size = Vector3.new(225.00, 225.00, 225.00)
Fog6.BrickColor = BrickColor.new("Really black")
Fog6.Parent = Fog

local Fog10 = Instance.new("MeshPart")
Fog10.Name = "Fog10"
Fog10.RenderFidelity = Enum.RenderFidelity.Automatic
Fog10.MeshId = "rbxassetid://11067917371"
Fog10.Transparency = 0.5249999761581421
Fog10.Color = Color3.new(0.07, 0.07, 0.07)
Fog10.CollisionFidelity = Enum.CollisionFidelity.Default
Fog10.Material = Enum.Material.SmoothPlastic
Fog10.Size = Vector3.new(285.00, 285.00, 285.00)
Fog10.BrickColor = BrickColor.new("Really black")
Fog10.Parent = Fog

local Fog8 = Instance.new("MeshPart")
Fog8.Name = "Fog8"
Fog8.RenderFidelity = Enum.RenderFidelity.Automatic
Fog8.MeshId = "rbxassetid://11067917371"
Fog8.Transparency = 0.6083333492279053
Fog8.Color = Color3.new(0.07, 0.07, 0.07)
Fog8.CollisionFidelity = Enum.CollisionFidelity.Default
Fog8.Material = Enum.Material.SmoothPlastic
Fog8.Size = Vector3.new(255.00, 255.00, 255.00)
Fog8.BrickColor = BrickColor.new("Really black")
Fog8.Parent = Fog

local Fog14 = Instance.new("MeshPart")
Fog14.Name = "Fog14"
Fog14.RenderFidelity = Enum.RenderFidelity.Automatic
Fog14.MeshId = "rbxassetid://11067917371"
Fog14.Transparency = 0.3583333194255829
Fog14.Color = Color3.new(0.07, 0.07, 0.07)
Fog14.CollisionFidelity = Enum.CollisionFidelity.Default
Fog14.Material = Enum.Material.SmoothPlastic
Fog14.Size = Vector3.new(345.00, 345.00, 345.00)
Fog14.BrickColor = BrickColor.new("Really black")
Fog14.Parent = Fog

local Fog23 = Instance.new("MeshPart")
Fog23.Name = "Fog23"
Fog23.RenderFidelity = Enum.RenderFidelity.Automatic
Fog23.MeshId = "rbxassetid://11067917371"
Fog23.Color = Color3.new(0.07, 0.07, 0.07)
Fog23.CollisionFidelity = Enum.CollisionFidelity.Default
Fog23.Material = Enum.Material.SmoothPlastic
Fog23.Size = Vector3.new(480.00, 480.00, 480.00)
Fog23.BrickColor = BrickColor.new("Really black")
Fog23.Parent = Fog

local Fog13 = Instance.new("MeshPart")
Fog13.Name = "Fog13"
Fog13.RenderFidelity = Enum.RenderFidelity.Automatic
Fog13.MeshId = "rbxassetid://11067917371"
Fog13.Transparency = 0.4000000059604645
Fog13.Color = Color3.new(0.07, 0.07, 0.07)
Fog13.CollisionFidelity = Enum.CollisionFidelity.Default
Fog13.Material = Enum.Material.SmoothPlastic
Fog13.Size = Vector3.new(330.00, 330.00, 330.00)
Fog13.BrickColor = BrickColor.new("Really black")
Fog13.Parent = Fog

local Fog12 = Instance.new("MeshPart")
Fog12.Name = "Fog12"
Fog12.RenderFidelity = Enum.RenderFidelity.Automatic
Fog12.MeshId = "rbxassetid://11067917371"
Fog12.Transparency = 0.4416666626930237
Fog12.Color = Color3.new(0.07, 0.07, 0.07)
Fog12.CollisionFidelity = Enum.CollisionFidelity.Default
Fog12.Material = Enum.Material.SmoothPlastic
Fog12.Size = Vector3.new(315.00, 315.00, 315.00)
Fog12.BrickColor = BrickColor.new("Really black")
Fog12.Parent = Fog

local Fog3 = Instance.new("MeshPart")
Fog3.Name = "Fog3"
Fog3.RenderFidelity = Enum.RenderFidelity.Automatic
Fog3.MeshId = "rbxassetid://11067917371"
Fog3.Transparency = 0.8166666626930237
Fog3.Color = Color3.new(0.07, 0.07, 0.07)
Fog3.CollisionFidelity = Enum.CollisionFidelity.Default
Fog3.Material = Enum.Material.SmoothPlastic
Fog3.Size = Vector3.new(180.00, 180.00, 180.00)
Fog3.BrickColor = BrickColor.new("Really black")
Fog3.Parent = Fog

local Fog18 = Instance.new("MeshPart")
Fog18.Name = "Fog18"
Fog18.RenderFidelity = Enum.RenderFidelity.Automatic
Fog18.MeshId = "rbxassetid://11067917371"
Fog18.Transparency = 0.19166666269302368
Fog18.Color = Color3.new(0.07, 0.07, 0.07)
Fog18.CollisionFidelity = Enum.CollisionFidelity.Default
Fog18.Material = Enum.Material.SmoothPlastic
Fog18.Size = Vector3.new(405.00, 405.00, 405.00)
Fog18.BrickColor = BrickColor.new("Really black")
Fog18.Parent = Fog

local Fog15 = Instance.new("MeshPart")
Fog15.Name = "Fog15"
Fog15.RenderFidelity = Enum.RenderFidelity.Automatic
Fog15.MeshId = "rbxassetid://11067917371"
Fog15.Transparency = 0.3166666626930237
Fog15.Color = Color3.new(0.07, 0.07, 0.07)
Fog15.CollisionFidelity = Enum.CollisionFidelity.Default
Fog15.Material = Enum.Material.SmoothPlastic
Fog15.Size = Vector3.new(360.00, 360.00, 360.00)
Fog15.BrickColor = BrickColor.new("Really black")
Fog15.Parent = Fog

local Fog22 = Instance.new("MeshPart")
Fog22.Name = "Fog22"
Fog22.RenderFidelity = Enum.RenderFidelity.Automatic
Fog22.MeshId = "rbxassetid://11067917371"
Fog22.Transparency = 0.02500000037252903
Fog22.Color = Color3.new(0.07, 0.07, 0.07)
Fog22.CollisionFidelity = Enum.CollisionFidelity.Default
Fog22.Material = Enum.Material.SmoothPlastic
Fog22.Size = Vector3.new(465.00, 465.00, 465.00)
Fog22.BrickColor = BrickColor.new("Really black")
Fog22.Parent = Fog

local Fog5 = Instance.new("MeshPart")
Fog5.Name = "Fog5"
Fog5.RenderFidelity = Enum.RenderFidelity.Automatic
Fog5.MeshId = "rbxassetid://11067917371"
Fog5.Transparency = 0.7333333492279053
Fog5.Color = Color3.new(0.07, 0.07, 0.07)
Fog5.CollisionFidelity = Enum.CollisionFidelity.Default
Fog5.Material = Enum.Material.SmoothPlastic
Fog5.Size = Vector3.new(210.00, 210.00, 210.00)
Fog5.BrickColor = BrickColor.new("Really black")
Fog5.Parent = Fog

local Fog9 = Instance.new("MeshPart")
Fog9.Name = "Fog9"
Fog9.RenderFidelity = Enum.RenderFidelity.Automatic
Fog9.MeshId = "rbxassetid://11067917371"
Fog9.Transparency = 0.5666666626930237
Fog9.Color = Color3.new(0.07, 0.07, 0.07)
Fog9.CollisionFidelity = Enum.CollisionFidelity.Default
Fog9.Material = Enum.Material.SmoothPlastic
Fog9.Size = Vector3.new(270.00, 270.00, 270.00)
Fog9.BrickColor = BrickColor.new("Really black")
Fog9.Parent = Fog

local Fog1 = Instance.new("MeshPart")
Fog1.Name = "Fog1"
Fog1.RenderFidelity = Enum.RenderFidelity.Automatic
Fog1.MeshId = "rbxassetid://11067917371"
Fog1.Transparency = 0.8999999761581421
Fog1.Color = Color3.new(0.07, 0.07, 0.07)
Fog1.CollisionFidelity = Enum.CollisionFidelity.Default
Fog1.Material = Enum.Material.SmoothPlastic
Fog1.Size = Vector3.new(150.00, 150.00, 150.00)
Fog1.BrickColor = BrickColor.new("Really black")
Fog1.Parent = Fog

local Fog21 = Instance.new("MeshPart")
Fog21.Name = "Fog21"
Fog21.RenderFidelity = Enum.RenderFidelity.Automatic
Fog21.MeshId = "rbxassetid://11067917371"
Fog21.Transparency = 0.06666667014360428
Fog21.Color = Color3.new(0.07, 0.07, 0.07)
Fog21.CollisionFidelity = Enum.CollisionFidelity.Default
Fog21.Material = Enum.Material.SmoothPlastic
Fog21.Size = Vector3.new(450.00, 450.00, 450.00)
Fog21.BrickColor = BrickColor.new("Really black")
Fog21.Parent = Fog

local Fog4 = Instance.new("MeshPart")
Fog4.Name = "Fog4"
Fog4.RenderFidelity = Enum.RenderFidelity.Automatic
Fog4.MeshId = "rbxassetid://11067917371"
Fog4.Transparency = 0.7749999761581421
Fog4.Color = Color3.new(0.07, 0.07, 0.07)
Fog4.CollisionFidelity = Enum.CollisionFidelity.Default
Fog4.Material = Enum.Material.SmoothPlastic
Fog4.Size = Vector3.new(195.00, 195.00, 195.00)
Fog4.BrickColor = BrickColor.new("Really black")
Fog4.Parent = Fog

local Fog19 = Instance.new("MeshPart")
Fog19.Name = "Fog19"
Fog19.RenderFidelity = Enum.RenderFidelity.Automatic
Fog19.MeshId = "rbxassetid://11067917371"
Fog19.Transparency = 0.15000000596046448
Fog19.Color = Color3.new(0.07, 0.07, 0.07)
Fog19.CollisionFidelity = Enum.CollisionFidelity.Default
Fog19.Material = Enum.Material.SmoothPlastic
Fog19.Size = Vector3.new(420.00, 420.00, 420.00)
Fog19.BrickColor = BrickColor.new("Really black")
Fog19.Parent = Fog

local Baseplate = Instance.new("Part")
Baseplate.Name = "Baseplate"
Baseplate.TopSurface = Enum.SurfaceType.Smooth
Baseplate.Color = Color3.new(0.36, 0.36, 0.36)
Baseplate.Anchored = true
Baseplate.Locked = true
Baseplate.Size = Vector3.new(2048.00, 16.00, 2048.00)
Baseplate.BottomSurface = Enum.SurfaceType.Smooth
Baseplate.BrickColor = BrickColor.new("Dark grey metallic")
Baseplate.Position = Vector3.new(0.00, -8.00, 0.00)
Baseplate.CFrame = CFrame.new(0.00, -8.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
Baseplate.Parent = World

local Texture = Instance.new("Texture")
Texture.Face = Enum.NormalId.Top
Texture.StudsPerTileU = 8
Texture.Transparency = 0.800000011920929
Texture.StudsPerTileV = 8
Texture.Color3 = Color3.new(0.00, 0.00, 0.00)
Texture.Texture = "rbxassetid://6372755229"
Texture.Parent = Baseplate

local Slider = Instance.new("ImageButton")
Slider.Name = "Slider"
Slider.BorderSizePixel = 0
Slider.BackgroundColor3 = Color3.new(0.00, 0.00, 0.00)
Slider.ImageTransparency = 1
Slider.AnchorPoint = Vector2.new(0.50, 0.50)
Slider.Image = "rbxasset://textures/ui/GuiImagePlaceholder.png"
Slider.Size = UDim2.new(0.00, 50.00, 1.00, 0.00)
Slider.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
Slider.BackgroundTransparency = 1
Slider.Position = UDim2.new(0.00, -1.00, 0.50, 0.00)
Slider.Parent = Viewport

local Frame_2 = Instance.new("Frame")
Frame_2.AnchorPoint = Vector2.new(0.50, 0.50)
Frame_2.Size = UDim2.new(0.00, 2.00, 1.00, 0.00)
Frame_2.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
Frame_2.Position = UDim2.new(0.50, 0.00, 0.50, 0.00)
Frame_2.BorderSizePixel = 0
Frame_2.BackgroundColor3 = Color3.new(0.54, 0.54, 0.58)
Frame_2.Parent = Slider

local ConnectionOutput = Instance.new("Frame")
ConnectionOutput.Name = "ConnectionOutput"
ConnectionOutput.LayoutOrder = 1
ConnectionOutput.AutomaticSize = Enum.AutomaticSize.X
ConnectionOutput.Size = UDim2.new(0.00, 16.00, 0.00, 16.00)
ConnectionOutput.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
ConnectionOutput.BorderSizePixel = 0
ConnectionOutput.BackgroundTransparency = 1
ConnectionOutput.BackgroundColor3 = Color3.new(1.00, 1.00, 1.00)
ConnectionOutput.Parent = Assets

local Type = Instance.new("TextLabel")
Type.Name = "Type"
Type.BorderSizePixel = 0
Type.BackgroundColor3 = Color3.new(1.00, 1.00, 1.00)
Type.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
Type.AnchorPoint = Vector2.new(0.00, 0.50)
Type.TextSize = 14
Type.Size = UDim2.new(0.00, 0.00, 0.00, 16.00)
Type.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
Type.Text = "Bounded Field"
Type.TextColor3 = Color3.new(1.00, 1.00, 1.00)
Type.AutomaticSize = Enum.AutomaticSize.X
Type.BackgroundTransparency = 1
Type.Position = UDim2.new(0.00, 18.00, 0.50, -1.00)
Type.Parent = ConnectionOutput

local Image = Instance.new("ImageButton")
Image.Name = "Image"
Image.ImageColor3 = Color3.new(1.00, 0.47, 0.47)
Image.Active = false
Image.BorderSizePixel = 0
Image.BackgroundColor3 = Color3.new(0.55, 0.88, 1.00)
Image.Selectable = false
Image.Image = "rbxassetid://75916662721884"
Image.Size = UDim2.new(0.00, 16.00, 0.00, 16.00)
Image.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
Image.BackgroundTransparency = 1
Image.Parent = ConnectionOutput

local Variable = Instance.new("Frame")
Variable.Name = "Variable"
Variable.LayoutOrder = 3
Variable.ClipsDescendants = true
Variable.Size = UDim2.new(1.00, 0.00, 0.00, 48.00)
Variable.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
Variable.Position = UDim2.new(0.00, 0.00, 0.00, 24.00)
Variable.BorderSizePixel = 0
Variable.BackgroundColor3 = Color3.new(0.28, 0.28, 0.28)
Variable.Parent = Assets

local TextLabel_13 = Instance.new("TextLabel")
TextLabel_13.BorderSizePixel = 0
TextLabel_13.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
TextLabel_13.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
TextLabel_13.TextSize = 14
TextLabel_13.Size = UDim2.new(1.00, 0.00, 0.00, 24.00)
TextLabel_13.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
TextLabel_13.Text = "Follow Origin"
TextLabel_13.TextColor3 = Color3.new(1.00, 1.00, 1.00)
TextLabel_13.BackgroundTransparency = 1
TextLabel_13.Position = UDim2.new(0.00, 0.00, 0.00, -1.00)
TextLabel_13.Parent = Variable

local TextBox = Instance.new("TextBox")
TextBox.BorderSizePixel = 0
TextBox.BackgroundColor3 = Color3.new(0.10, 0.10, 0.10)
TextBox.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
TextBox.TextSize = 14
TextBox.Size = UDim2.new(1.00, -16.00, 0.00, 16.00)
TextBox.TextColor3 = Color3.new(1.00, 1.00, 1.00)
TextBox.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
TextBox.Text = ""
TextBox.BackgroundTransparency = 0.5
TextBox.Position = UDim2.new(0.00, 8.00, 0.00, 26.00)
TextBox.Parent = Variable

local UIStroke_13 = Instance.new("UIStroke")
UIStroke_13.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke_13.Color = Color3.new(0.54, 0.54, 0.58)
UIStroke_13.Parent = TextBox

local UICorner_13 = Instance.new("UICorner")
UICorner_13.CornerRadius = UDim.new(0.00, 4.00)
UICorner_13.Parent = TextBox

local NodeMove = Instance.new("Sound")
NodeMove.Name = "NodeMove"
NodeMove.SoundId = "rbxassetid://75290320204186"
NodeMove.Parent = Assets

local Input = Instance.new("Frame")
Input.Name = "Input"
Input.LayoutOrder = 1
Input.ClipsDescendants = true
Input.Size = UDim2.new(1.00, 0.00, 0.00, 24.00)
Input.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
Input.Position = UDim2.new(0.00, 0.00, 0.00, 24.00)
Input.BorderSizePixel = 0
Input.BackgroundColor3 = Color3.new(0.22, 0.22, 0.22)
Input.Parent = Assets

local TextLabel_14 = Instance.new("TextLabel")
TextLabel_14.BorderSizePixel = 0
TextLabel_14.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
TextLabel_14.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
TextLabel_14.TextSize = 14
TextLabel_14.Size = UDim2.new(1.00, 0.00, 0.00, 24.00)
TextLabel_14.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
TextLabel_14.Text = "Origin"
TextLabel_14.TextColor3 = Color3.new(1.00, 1.00, 1.00)
TextLabel_14.BackgroundTransparency = 1
TextLabel_14.Position = UDim2.new(0.00, 0.00, 0.00, -1.00)
TextLabel_14.Parent = Input

local Input_1 = Instance.new("ImageButton")
Input_1.Name = "Input"
Input_1.Active = false
Input_1.BorderSizePixel = 0
Input_1.BackgroundColor3 = Color3.new(1.00, 1.00, 1.00)
Input_1.Selectable = false
Input_1.AnchorPoint = Vector2.new(0.00, 0.50)
Input_1.Image = "rbxassetid://90792136443091"
Input_1.Size = UDim2.new(0.00, 16.00, 0.00, 16.00)
Input_1.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
Input_1.BackgroundTransparency = 1
Input_1.Position = UDim2.new(0.00, 3.00, 0.50, 1.00)
Input_1.Parent = TextLabel_14

local TextBox_1 = Instance.new("TextBox")
TextBox_1.BorderSizePixel = 0
TextBox_1.BackgroundColor3 = Color3.new(0.10, 0.10, 0.10)
TextBox_1.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
TextBox_1.TextSize = 14
TextBox_1.Size = UDim2.new(1.00, -16.00, 0.00, 16.00)
TextBox_1.TextColor3 = Color3.new(1.00, 1.00, 1.00)
TextBox_1.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
TextBox_1.Text = ""
TextBox_1.BackgroundTransparency = 0.5
TextBox_1.Position = UDim2.new(0.00, 8.00, 0.00, 26.00)
TextBox_1.Parent = Input

local UIStroke_14 = Instance.new("UIStroke")
UIStroke_14.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke_14.Color = Color3.new(0.54, 0.54, 0.58)
UIStroke_14.Parent = TextBox_1

local UICorner_14 = Instance.new("UICorner")
UICorner_14.CornerRadius = UDim.new(0.00, 4.00)
UICorner_14.Parent = TextBox_1

local ComponentExample = Instance.new("Frame")
ComponentExample.Name = "ComponentExample"
ComponentExample.LayoutOrder = 1
ComponentExample.ClipsDescendants = true
ComponentExample.Size = UDim2.new(1.00, 0.00, 0.00, 24.00)
ComponentExample.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
ComponentExample.Position = UDim2.new(0.00, 0.00, 0.00, 24.00)
ComponentExample.BorderSizePixel = 0
ComponentExample.BackgroundColor3 = Color3.new(0.22, 0.22, 0.22)
ComponentExample.Parent = Assets

local TextLabel_15 = Instance.new("TextLabel")
TextLabel_15.BorderSizePixel = 0
TextLabel_15.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
TextLabel_15.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
TextLabel_15.TextSize = 14
TextLabel_15.Size = UDim2.new(1.00, 0.00, 0.00, 24.00)
TextLabel_15.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
TextLabel_15.Text = "Origin"
TextLabel_15.TextColor3 = Color3.new(1.00, 1.00, 1.00)
TextLabel_15.BackgroundTransparency = 1
TextLabel_15.Position = UDim2.new(0.00, 0.00, 0.00, -1.00)
TextLabel_15.Parent = ComponentExample

local Output_2 = Instance.new("ImageButton")
Output_2.Name = "Output"
Output_2.Active = false
Output_2.BorderSizePixel = 0
Output_2.BackgroundColor3 = Color3.new(0.55, 0.88, 1.00)
Output_2.Selectable = false
Output_2.AnchorPoint = Vector2.new(1.00, 0.50)
Output_2.Size = UDim2.new(0.00, 16.00, 0.00, 16.00)
Output_2.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
Output_2.BackgroundTransparency = 1
Output_2.Position = UDim2.new(1.00, -3.00, 0.50, 1.00)
Output_2.Parent = TextLabel_15

local Input_2 = Instance.new("ImageButton")
Input_2.Name = "Input"
Input_2.Active = false
Input_2.BorderSizePixel = 0
Input_2.BackgroundColor3 = Color3.new(1.00, 1.00, 1.00)
Input_2.Selectable = false
Input_2.AnchorPoint = Vector2.new(0.00, 0.50)
Input_2.Image = "rbxassetid://90792136443091"
Input_2.Size = UDim2.new(0.00, 16.00, 0.00, 16.00)
Input_2.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
Input_2.BackgroundTransparency = 1
Input_2.Position = UDim2.new(0.00, 3.00, 0.50, 1.00)
Input_2.Parent = TextLabel_15

local TextBox_2 = Instance.new("TextBox")
TextBox_2.BorderSizePixel = 0
TextBox_2.BackgroundColor3 = Color3.new(0.10, 0.10, 0.10)
TextBox_2.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
TextBox_2.TextSize = 14
TextBox_2.Size = UDim2.new(1.00, -16.00, 0.00, 16.00)
TextBox_2.TextColor3 = Color3.new(1.00, 1.00, 1.00)
TextBox_2.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
TextBox_2.Text = ""
TextBox_2.BackgroundTransparency = 0.5
TextBox_2.Position = UDim2.new(0.00, 8.00, 0.00, 26.00)
TextBox_2.Parent = ComponentExample

local UICorner_15 = Instance.new("UICorner")
UICorner_15.CornerRadius = UDim.new(0.00, 4.00)
UICorner_15.Parent = TextBox_2

local UIStroke_15 = Instance.new("UIStroke")
UIStroke_15.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
UIStroke_15.Color = Color3.new(0.54, 0.54, 0.58)
UIStroke_15.Parent = TextBox_2

local ConnectionInput = Instance.new("Frame")
ConnectionInput.Name = "ConnectionInput"
ConnectionInput.LayoutOrder = -1
ConnectionInput.AutomaticSize = Enum.AutomaticSize.X
ConnectionInput.Size = UDim2.new(0.00, 16.00, 0.00, 16.00)
ConnectionInput.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
ConnectionInput.BorderSizePixel = 0
ConnectionInput.BackgroundTransparency = 1
ConnectionInput.BackgroundColor3 = Color3.new(1.00, 1.00, 1.00)
ConnectionInput.Parent = Assets

local Type_1 = Instance.new("TextLabel")
Type_1.Name = "Type"
Type_1.BorderSizePixel = 0
Type_1.BackgroundColor3 = Color3.new(1.00, 1.00, 1.00)
Type_1.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
Type_1.AnchorPoint = Vector2.new(0.00, 0.50)
Type_1.TextSize = 14
Type_1.Size = UDim2.new(0.00, 0.00, 0.00, 16.00)
Type_1.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
Type_1.Text = "Entity"
Type_1.TextColor3 = Color3.new(1.00, 1.00, 1.00)
Type_1.AutomaticSize = Enum.AutomaticSize.X
Type_1.BackgroundTransparency = 1
Type_1.Position = UDim2.new(0.00, 18.00, 0.50, -1.00)
Type_1.Parent = ConnectionInput

local Image_1 = Instance.new("ImageButton")
Image_1.Name = "Image"
Image_1.ImageColor3 = Color3.new(0.47, 0.71, 1.00)
Image_1.Active = false
Image_1.BorderSizePixel = 0
Image_1.BackgroundColor3 = Color3.new(0.55, 0.88, 1.00)
Image_1.Selectable = false
Image_1.Image = "rbxassetid://75916662721884"
Image_1.Size = UDim2.new(0.00, 16.00, 0.00, 16.00)
Image_1.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
Image_1.BackgroundTransparency = 1
Image_1.Parent = ConnectionInput

local Node = Instance.new("CanvasGroup")
Node.Name = "Node"
Node.BorderSizePixel = 0
Node.BackgroundColor3 = Color3.new(0.29, 0.29, 0.36)
Node.AutomaticSize = Enum.AutomaticSize.Y
Node.Size = UDim2.new(0.00, 192.00, 0.00, 0.00)
Node.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
Node.Position = UDim2.new(0.00, 192.00, 0.00, 192.00)
Node.Parent = Assets

local Container_2 = Instance.new("ImageButton")
Container_2.Name = "Container"
Container_2.Active = false
Container_2.BorderSizePixel = 0
Container_2.BackgroundColor3 = Color3.new(1.00, 1.00, 1.00)
Container_2.ImageTransparency = 1
Container_2.Selectable = false
Container_2.AutomaticSize = Enum.AutomaticSize.Y
Container_2.Size = UDim2.new(1.00, 0.00, 0.00, 0.00)
Container_2.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
Container_2.BackgroundTransparency = 1
Container_2.Parent = Node

local UIListLayout_3 = Instance.new("UIListLayout")
UIListLayout_3.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout_3.Parent = Container_2

local TitleCard_1 = Instance.new("Frame")
TitleCard_1.Name = "TitleCard"
TitleCard_1.Size = UDim2.new(1.00, 0.00, 0.00, 24.00)
TitleCard_1.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
TitleCard_1.BorderSizePixel = 0
TitleCard_1.ZIndex = 2
TitleCard_1.BackgroundColor3 = Color3.new(0.27, 0.43, 0.49)
TitleCard_1.Parent = Container_2

local TextLabel_16 = Instance.new("TextLabel")
TextLabel_16.BorderSizePixel = 0
TextLabel_16.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
TextLabel_16.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
TextLabel_16.TextSize = 14
TextLabel_16.Size = UDim2.new(1.00, 0.00, 1.00, 0.00)
TextLabel_16.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
TextLabel_16.Text = "Create Bounded Field"
TextLabel_16.TextColor3 = Color3.new(1.00, 1.00, 1.00)
TextLabel_16.BackgroundTransparency = 1
TextLabel_16.Position = UDim2.new(0.00, 0.00, 0.00, -1.00)
TextLabel_16.Parent = TitleCard_1

local Frame_3 = Instance.new("Frame")
Frame_3.AnchorPoint = Vector2.new(0.00, 0.50)
Frame_3.Size = UDim2.new(1.00, 0.00, 0.00, 2.00)
Frame_3.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
Frame_3.Position = UDim2.new(0.00, 0.00, 1.00, -1.00)
Frame_3.BorderSizePixel = 0
Frame_3.BackgroundColor3 = Color3.new(0.54, 0.54, 0.58)
Frame_3.Parent = TitleCard_1

local UICorner_16 = Instance.new("UICorner")
UICorner_16.CornerRadius = UDim.new(0.00, 4.00)
UICorner_16.Parent = Node

local UIStroke_16 = Instance.new("UIStroke")
UIStroke_16.Color = Color3.new(0.54, 0.54, 0.58)
UIStroke_16.Thickness = 2
UIStroke_16.Parent = Node

local NodeListContainer_1 = Instance.new("Frame")
NodeListContainer_1.Name = "NodeListContainer"
NodeListContainer_1.AutomaticSize = Enum.AutomaticSize.Y
NodeListContainer_1.Size = UDim2.new(1.00, 0.00, 0.00, 48.00)
NodeListContainer_1.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
NodeListContainer_1.BorderSizePixel = 0
NodeListContainer_1.BackgroundTransparency = 0.5
NodeListContainer_1.BackgroundColor3 = Color3.new(0.00, 0.00, 0.00)
NodeListContainer_1.Parent = Assets

local NodeData_1 = Instance.new("TextLabel")
NodeData_1.Name = "NodeData"
NodeData_1.TextWrapped = true
NodeData_1.BorderSizePixel = 0
NodeData_1.TextYAlignment = Enum.TextYAlignment.Top
NodeData_1.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
NodeData_1.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
NodeData_1.TextXAlignment = Enum.TextXAlignment.Left
NodeData_1.TextSize = 14
NodeData_1.Size = UDim2.new(1.00, -12.00, 0.00, 28.00)
NodeData_1.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
NodeData_1.Text = "This is the constructor node for Bounded Fields. It takes an Entity as its origin and an optional Size vector, and is used to define areas for targeting, detection, and spatial effects. TestTestTestTestTestTestTestTestTestTestTestTestTestTest"
NodeData_1.TextColor3 = Color3.new(1.00, 1.00, 1.00)
NodeData_1.AutomaticSize = Enum.AutomaticSize.Y
NodeData_1.BackgroundTransparency = 1
NodeData_1.Position = UDim2.new(0.00, 6.00, 0.00, 20.00)
NodeData_1.Parent = NodeListContainer_1

task.defer(script.Destroy, script)

return nil
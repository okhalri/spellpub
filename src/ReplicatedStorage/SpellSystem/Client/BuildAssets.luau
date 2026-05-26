local dict = {}
dict.Assets = Instance.new("Folder")
dict.Assets.Name = "Assets"
dict.Assets.Parent = game:GetService("ReplicatedStorage"):WaitForChild("SpellSystem"):WaitForChild("Client")

dict.NodeListContainer = Instance.new("Frame")
dict.NodeListContainer.Name = "NodeListContainer"
dict.NodeListContainer.AutomaticSize = Enum.AutomaticSize.Y
dict.NodeListContainer.Size = UDim2.new(1.00, 0.00, 0.00, 48.00)
dict.NodeListContainer.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.NodeListContainer.BorderSizePixel = 0
dict.NodeListContainer.BackgroundTransparency = 0.5
dict.NodeListContainer.BackgroundColor3 = Color3.new(0.00, 0.00, 0.00)
dict.NodeListContainer.Parent = dict.Assets

dict.TitleContainer = Instance.new("Frame")
dict.TitleContainer.Name = "TitleContainer"
dict.TitleContainer.Size = UDim2.new(0.00, 0.00, 0.00, 22.00)
dict.TitleContainer.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.TitleContainer.Position = UDim2.new(0.00, 6.00, 0.00, 0.00)
dict.TitleContainer.BorderSizePixel = 0
dict.TitleContainer.BackgroundTransparency = 1
dict.TitleContainer.BackgroundColor3 = Color3.new(1.00, 1.00, 1.00)
dict.TitleContainer.Parent = dict.NodeListContainer

dict.NodeName = Instance.new("TextLabel")
dict.NodeName.Name = "NodeName"
dict.NodeName.BorderSizePixel = 0
dict.NodeName.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
dict.NodeName.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
dict.NodeName.TextXAlignment = Enum.TextXAlignment.Left
dict.NodeName.TextSize = 18
dict.NodeName.Size = UDim2.new(0.00, 0.00, 0.00, 20.00)
dict.NodeName.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.NodeName.Text = "Create Bounded Field"
dict.NodeName.TextColor3 = Color3.new(1.00, 1.00, 1.00)
dict.NodeName.AutomaticSize = Enum.AutomaticSize.X
dict.NodeName.BackgroundTransparency = 1
dict.NodeName.Position = UDim2.new(0.00, 6.00, 0.00, 0.00)
dict.NodeName.Parent = dict.TitleContainer

dict.Connections = Instance.new("Frame")
dict.Connections.Name = "Connections"
dict.Connections.Size = UDim2.new(0.00, 205.00, 0.00, 20.00)
dict.Connections.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.Connections.Position = UDim2.new(1.00, 0.00, 0.00, 18.00)
dict.Connections.BorderSizePixel = 0
dict.Connections.BackgroundTransparency = 1
dict.Connections.BackgroundColor3 = Color3.new(1.00, 1.00, 1.00)
dict.Connections.Parent = dict.TitleContainer

dict.Arrow = Instance.new("ImageButton")
dict.Arrow.Name = "Arrow"
dict.Arrow.Active = false
dict.Arrow.BorderSizePixel = 0
dict.Arrow.BackgroundColor3 = Color3.new(0.55, 0.88, 1.00)
dict.Arrow.Selectable = false
dict.Arrow.AnchorPoint = Vector2.new(1.00, 0.50)
dict.Arrow.Image = "rbxassetid://134464243643779"
dict.Arrow.Size = UDim2.new(0.00, 16.00, 0.00, 16.00)
dict.Arrow.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.Arrow.BackgroundTransparency = 1
dict.Arrow.Position = UDim2.new(1.00, -3.00, 0.50, 1.00)
dict.Arrow.Parent = dict.Connections

dict.UIListLayout = Instance.new("UIListLayout")
dict.UIListLayout.FillDirection = Enum.FillDirection.Horizontal
dict.UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
dict.UIListLayout.Padding = UDim.new(0.00, 10.00)
dict.UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
dict.UIListLayout.Parent = dict.Connections

dict.NodeData = Instance.new("TextLabel")
dict.NodeData.Name = "NodeData"
dict.NodeData.TextWrapped = true
dict.NodeData.BorderSizePixel = 0
dict.NodeData.TextYAlignment = Enum.TextYAlignment.Top
dict.NodeData.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
dict.NodeData.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
dict.NodeData.TextXAlignment = Enum.TextXAlignment.Left
dict.NodeData.TextSize = 14
dict.NodeData.Size = UDim2.new(1.00, -12.00, 0.00, 28.00)
dict.NodeData.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.NodeData.Text = "This is the constructor node for Bounded Fields. It takes an Entity as its origin and an optional Size vector, and is used to define areas for targeting, detection, and spatial effects. TestTestTestTestTestTestTestTestTestTestTestTestTestTest"
dict.NodeData.TextColor3 = Color3.new(1.00, 1.00, 1.00)
dict.NodeData.AutomaticSize = Enum.AutomaticSize.Y
dict.NodeData.BackgroundTransparency = 1
dict.NodeData.Position = UDim2.new(0.00, 6.00, 0.00, 35.00)
dict.NodeData.Parent = dict.NodeListContainer

dict.Complexity = Instance.new("Frame")
dict.Complexity.Name = "Complexity"
dict.Complexity.ClipsDescendants = true
dict.Complexity.AnchorPoint = Vector2.new(1.00, 1.00)
dict.Complexity.Size = UDim2.new(0.00, 120.00, 0.00, 20.00)
dict.Complexity.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.Complexity.Position = UDim2.new(1.00, 0.00, 1.00, 26.00)
dict.Complexity.BorderSizePixel = 0
dict.Complexity.BackgroundTransparency = 0.800000011920929
dict.Complexity.BackgroundColor3 = Color3.new(0.00, 0.00, 0.00)
dict.Complexity.Parent = dict.NodeData

dict.TextLabel = Instance.new("TextLabel")
dict.TextLabel.BorderSizePixel = 0
dict.TextLabel.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
dict.TextLabel.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
dict.TextLabel.TextSize = 14
dict.TextLabel.Size = UDim2.new(1.00, 0.00, 1.00, 0.00)
dict.TextLabel.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.TextLabel.Text = "Complexity:  5"
dict.TextLabel.TextColor3 = Color3.new(1.00, 1.00, 1.00)
dict.TextLabel.BackgroundTransparency = 1
dict.TextLabel.Position = UDim2.new(0.00, 0.00, 0.00, -1.00)
dict.TextLabel.Parent = dict.Complexity

dict.UIStroke = Instance.new("UIStroke")
dict.UIStroke.Color = Color3.new(0.54, 0.54, 0.58)
dict.UIStroke.Thickness = 2
dict.UIStroke.Parent = dict.Complexity

dict.UICorner = Instance.new("UICorner")
dict.UICorner.CornerRadius = UDim.new(0.00, 4.00)
dict.UICorner.Parent = dict.Complexity

dict.Insert_Node = Instance.new("ImageButton")
dict.Insert_Node.Name = "Insert Node"
dict.Insert_Node.Active = false
dict.Insert_Node.BorderSizePixel = 0
dict.Insert_Node.BackgroundColor3 = Color3.new(0.25, 0.25, 0.51)
dict.Insert_Node.Selectable = false
dict.Insert_Node.AnchorPoint = Vector2.new(0.00, 1.00)
dict.Insert_Node.Size = UDim2.new(0.00, 96.00, 0.00, 20.00)
dict.Insert_Node.ClipsDescendants = true
dict.Insert_Node.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.Insert_Node.Position = UDim2.new(0.00, 2.00, 1.00, 26.00)
dict.Insert_Node.Parent = dict.NodeData

dict.UIStroke_1 = Instance.new("UIStroke")
dict.UIStroke_1.Color = Color3.new(0.54, 0.54, 0.58)
dict.UIStroke_1.Thickness = 2
dict.UIStroke_1.Parent = dict.Insert_Node

dict.TextLabel_1 = Instance.new("TextLabel")
dict.TextLabel_1.BorderSizePixel = 0
dict.TextLabel_1.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
dict.TextLabel_1.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
dict.TextLabel_1.TextSize = 14
dict.TextLabel_1.Size = UDim2.new(1.00, 0.00, 1.00, 0.00)
dict.TextLabel_1.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.TextLabel_1.Text = "Insert Node"
dict.TextLabel_1.TextColor3 = Color3.new(1.00, 1.00, 1.00)
dict.TextLabel_1.BackgroundTransparency = 1
dict.TextLabel_1.Position = UDim2.new(0.00, 0.00, 0.00, -1.00)
dict.TextLabel_1.Parent = dict.Insert_Node

dict.UICorner_1 = Instance.new("UICorner")
dict.UICorner_1.CornerRadius = UDim.new(0.00, 4.00)
dict.UICorner_1.Parent = dict.Insert_Node

dict.ManaCost = Instance.new("Frame")
dict.ManaCost.Name = "ManaCost"
dict.ManaCost.ClipsDescendants = true
dict.ManaCost.AnchorPoint = Vector2.new(1.00, 1.00)
dict.ManaCost.Size = UDim2.new(0.00, 71.00, 0.00, 20.00)
dict.ManaCost.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.ManaCost.Position = UDim2.new(1.00, -134.00, 1.00, 26.00)
dict.ManaCost.BorderSizePixel = 0
dict.ManaCost.BackgroundTransparency = 0.800000011920929
dict.ManaCost.BackgroundColor3 = Color3.new(0.00, 0.00, 0.00)
dict.ManaCost.Parent = dict.NodeData

dict.TextLabel_2 = Instance.new("TextLabel")
dict.TextLabel_2.BorderSizePixel = 0
dict.TextLabel_2.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
dict.TextLabel_2.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
dict.TextLabel_2.TextSize = 14
dict.TextLabel_2.Size = UDim2.new(1.00, 0.00, 1.00, 0.00)
dict.TextLabel_2.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.TextLabel_2.Text = "Mana: 5"
dict.TextLabel_2.TextColor3 = Color3.new(1.00, 1.00, 1.00)
dict.TextLabel_2.BackgroundTransparency = 1
dict.TextLabel_2.Position = UDim2.new(0.00, 0.00, 0.00, -1.00)
dict.TextLabel_2.Parent = dict.ManaCost

dict.UIStroke_2 = Instance.new("UIStroke")
dict.UIStroke_2.Color = Color3.new(0.54, 0.54, 0.58)
dict.UIStroke_2.Thickness = 2
dict.UIStroke_2.Parent = dict.ManaCost

dict.UICorner_2 = Instance.new("UICorner")
dict.UICorner_2.CornerRadius = UDim.new(0.00, 4.00)
dict.UICorner_2.Parent = dict.ManaCost

dict.More_Details = Instance.new("ImageButton")
dict.More_Details.Name = "More Details"
dict.More_Details.Active = false
dict.More_Details.BorderSizePixel = 0
dict.More_Details.BackgroundColor3 = Color3.new(0.25, 0.25, 0.51)
dict.More_Details.Selectable = false
dict.More_Details.AnchorPoint = Vector2.new(0.00, 1.00)
dict.More_Details.Size = UDim2.new(0.00, 144.00, 0.00, 20.00)
dict.More_Details.ClipsDescendants = true
dict.More_Details.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.More_Details.Position = UDim2.new(0.00, 110.00, 1.00, 26.00)
dict.More_Details.Parent = dict.NodeData

dict.UIStroke_3 = Instance.new("UIStroke")
dict.UIStroke_3.Color = Color3.new(0.54, 0.54, 0.58)
dict.UIStroke_3.Thickness = 2
dict.UIStroke_3.Parent = dict.More_Details

dict.TextLabel_3 = Instance.new("TextLabel")
dict.TextLabel_3.BorderSizePixel = 0
dict.TextLabel_3.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
dict.TextLabel_3.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
dict.TextLabel_3.TextSize = 14
dict.TextLabel_3.Size = UDim2.new(1.00, 0.00, 1.00, 0.00)
dict.TextLabel_3.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.TextLabel_3.Text = "View More Details"
dict.TextLabel_3.TextColor3 = Color3.new(1.00, 1.00, 1.00)
dict.TextLabel_3.BackgroundTransparency = 1
dict.TextLabel_3.Position = UDim2.new(0.00, 0.00, 0.00, -1.00)
dict.TextLabel_3.Parent = dict.More_Details

dict.UICorner_3 = Instance.new("UICorner")
dict.UICorner_3.CornerRadius = UDim.new(0.00, 4.00)
dict.UICorner_3.Parent = dict.More_Details

dict.SpacingFrame = Instance.new("Frame")
dict.SpacingFrame.Name = "SpacingFrame"
dict.SpacingFrame.Size = UDim2.new(0.00, 1.00, 0.00, 1.00)
dict.SpacingFrame.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.SpacingFrame.Position = UDim2.new(0.00, 0.00, 1.00, 32.00)
dict.SpacingFrame.BorderSizePixel = 0
dict.SpacingFrame.BackgroundTransparency = 1
dict.SpacingFrame.BackgroundColor3 = Color3.new(1.00, 1.00, 1.00)
dict.SpacingFrame.Parent = dict.NodeData

dict.NodeClass = Instance.new("TextLabel")
dict.NodeClass.Name = "NodeClass"
dict.NodeClass.BorderSizePixel = 0
dict.NodeClass.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
dict.NodeClass.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
dict.NodeClass.AnchorPoint = Vector2.new(1.00, 0.00)
dict.NodeClass.TextXAlignment = Enum.TextXAlignment.Left
dict.NodeClass.TextSize = 14
dict.NodeClass.Size = UDim2.new(0.00, 0.00, 0.00, 20.00)
dict.NodeClass.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.NodeClass.Text = "Bounded Field"
dict.NodeClass.TextColor3 = Color3.new(1.00, 1.00, 1.00)
dict.NodeClass.AutomaticSize = Enum.AutomaticSize.X
dict.NodeClass.BackgroundTransparency = 1
dict.NodeClass.Position = UDim2.new(1.00, -4.00, 0.00, -1.00)
dict.NodeClass.Parent = dict.NodeListContainer

dict.Output = Instance.new("Frame")
dict.Output.Name = "Output"
dict.Output.LayoutOrder = 5
dict.Output.ClipsDescendants = true
dict.Output.Size = UDim2.new(1.00, 0.00, 0.00, 24.00)
dict.Output.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.Output.Position = UDim2.new(0.00, 0.00, 0.00, 24.00)
dict.Output.BorderSizePixel = 0
dict.Output.BackgroundColor3 = Color3.new(0.22, 0.22, 0.22)
dict.Output.Parent = dict.Assets

dict.TextLabel_4 = Instance.new("TextLabel")
dict.TextLabel_4.BorderSizePixel = 0
dict.TextLabel_4.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
dict.TextLabel_4.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
dict.TextLabel_4.TextSize = 14
dict.TextLabel_4.Size = UDim2.new(1.00, 0.00, 0.00, 24.00)
dict.TextLabel_4.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.TextLabel_4.Text = "Bounded Field"
dict.TextLabel_4.TextColor3 = Color3.new(1.00, 1.00, 1.00)
dict.TextLabel_4.BackgroundTransparency = 1
dict.TextLabel_4.Position = UDim2.new(0.00, 0.00, 0.00, -1.00)
dict.TextLabel_4.Parent = dict.Output

dict.Output_1 = Instance.new("ImageButton")
dict.Output_1.Name = "Output"
dict.Output_1.Active = false
dict.Output_1.BorderSizePixel = 0
dict.Output_1.BackgroundColor3 = Color3.new(0.55, 0.88, 1.00)
dict.Output_1.Selectable = false
dict.Output_1.AnchorPoint = Vector2.new(1.00, 0.50)
dict.Output_1.Size = UDim2.new(0.00, 16.00, 0.00, 16.00)
dict.Output_1.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.Output_1.BackgroundTransparency = 1
dict.Output_1.Position = UDim2.new(1.00, -3.00, 0.50, 1.00)
dict.Output_1.Parent = dict.TextLabel_4

dict.ScreenGui = Instance.new("ScreenGui")
dict.ScreenGui.IgnoreGuiInset = true
dict.ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
dict.ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
dict.ScreenGui.Parent = dict.Assets

dict.NodeList = Instance.new("CanvasGroup")
dict.NodeList.Name = "NodeList"
dict.NodeList.ZIndex = 3
dict.NodeList.BorderSizePixel = 0
dict.NodeList.BackgroundColor3 = Color3.new(0.29, 0.29, 0.36)
dict.NodeList.Size = UDim2.new(0.00, 600.00, 0.00, 360.00)
dict.NodeList.Visible = false
dict.NodeList.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.NodeList.Position = UDim2.new(0.00, 300.00, 0.00, 126.00)
dict.NodeList.Parent = dict.ScreenGui

dict.InputSink = Instance.new("ImageButton")
dict.InputSink.Name = "InputSink"
dict.InputSink.Active = false
dict.InputSink.ZIndex = -1
dict.InputSink.BorderSizePixel = 0
dict.InputSink.BackgroundColor3 = Color3.new(1.00, 1.00, 1.00)
dict.InputSink.ImageTransparency = 1
dict.InputSink.Selectable = false
dict.InputSink.Size = UDim2.new(1.00, 0.00, 1.00, 0.00)
dict.InputSink.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.InputSink.BackgroundTransparency = 1
dict.InputSink.Parent = dict.NodeList

dict.NodeList_1 = Instance.new("ScrollingFrame")
dict.NodeList_1.Name = "NodeList"
dict.NodeList_1.ScrollingDirection = Enum.ScrollingDirection.Y
dict.NodeList_1.ZIndex = 0
dict.NodeList_1.BorderSizePixel = 0
dict.NodeList_1.CanvasSize = UDim2.new(0.00, 0.00, 0.00, 0.00)
dict.NodeList_1.HorizontalScrollBarInset = Enum.ScrollBarInset.Always
dict.NodeList_1.AnchorPoint = Vector2.new(0.50, 1.00)
dict.NodeList_1.BackgroundColor3 = Color3.new(1.00, 1.00, 1.00)
dict.NodeList_1.ClipsDescendants = false
dict.NodeList_1.Size = UDim2.new(1.00, 0.00, 1.00, -36.00)
dict.NodeList_1.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.NodeList_1.ScrollBarThickness = 6
dict.NodeList_1.Selectable = false
dict.NodeList_1.BackgroundTransparency = 1
dict.NodeList_1.Position = UDim2.new(0.50, 0.00, 1.00, 0.00)
dict.NodeList_1.Parent = dict.NodeList

dict.UIListLayout_1 = Instance.new("UIListLayout")
dict.UIListLayout_1.Parent = dict.NodeList_1

dict.TitleCard = Instance.new("Frame")
dict.TitleCard.Name = "TitleCard"
dict.TitleCard.Size = UDim2.new(1.00, 0.00, 0.00, 36.00)
dict.TitleCard.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.TitleCard.BorderSizePixel = 0
dict.TitleCard.ZIndex = 2
dict.TitleCard.BackgroundColor3 = Color3.new(0.18, 0.18, 0.36)
dict.TitleCard.Parent = dict.NodeList

dict.Container = Instance.new("Frame")
dict.Container.Name = "Container"
dict.Container.AnchorPoint = Vector2.new(0.50, 0.50)
dict.Container.Size = UDim2.new(0.00, 300.00, 0.00, 0.00)
dict.Container.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.Container.Position = UDim2.new(0.75, 0.00, 0.50, -1.00)
dict.Container.BorderSizePixel = 0
dict.Container.BackgroundColor3 = Color3.new(1.00, 1.00, 1.00)
dict.Container.Parent = dict.TitleCard
dict.TextLabel_5 = Instance.new("TextBox")
dict.TextLabel_5.Name = "TextLabel"
dict.TextLabel_5.Active = false
dict.TextLabel_5.BorderSizePixel = 0
dict.TextLabel_5.BackgroundColor3 = Color3.new(0.23, 0.23, 0.23)
dict.TextLabel_5.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
dict.TextLabel_5.AnchorPoint = Vector2.new(0.50, 0.50)
dict.TextLabel_5.TextSize = 14
dict.TextLabel_5.Size = UDim2.new(0.00, 130.00, 0.00, 24.00)
dict.TextLabel_5.TextColor3 = Color3.new(1.00, 1.00, 1.00)
dict.TextLabel_5.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.TextLabel_5.Text = ""
dict.TextLabel_5.Selectable = false
dict.TextLabel_5.BackgroundTransparency = 0.5
dict.TextLabel_5.Position = UDim2.new(0.25, 18.00, 0.50, -1.00)
dict.TextLabel_5.Parent = dict.Container

dict.UICorner_4 = Instance.new("UICorner")
dict.UICorner_4.CornerRadius = UDim.new(0.00, 4.00)
dict.UICorner_4.Parent = dict.TextLabel_5

dict.UIStroke_4 = Instance.new("UIStroke")
dict.UIStroke_4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
dict.UIStroke_4.Color = Color3.new(0.54, 0.54, 0.58)
dict.UIStroke_4.Parent = dict.TextLabel_5

dict.UIListLayout_2 = Instance.new("UIListLayout")
dict.UIListLayout_2.FillDirection = Enum.FillDirection.Horizontal
dict.UIListLayout_2.HorizontalAlignment = Enum.HorizontalAlignment.Center
dict.UIListLayout_2.HorizontalFlex = Enum.UIFlexAlignment.SpaceEvenly
dict.UIListLayout_2.VerticalAlignment = Enum.VerticalAlignment.Center
dict.UIListLayout_2.SortOrder = Enum.SortOrder.LayoutOrder
dict.UIListLayout_2.Parent = dict.Container

dict.TextLabel_6 = Instance.new("TextBox")
dict.TextLabel_6.Name = "TextLabel"
dict.TextLabel_6.Active = false
dict.TextLabel_6.BorderSizePixel = 0
dict.TextLabel_6.BackgroundColor3 = Color3.new(0.23, 0.23, 0.23)
dict.TextLabel_6.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
dict.TextLabel_6.AnchorPoint = Vector2.new(0.50, 0.50)
dict.TextLabel_6.TextSize = 14
dict.TextLabel_6.Size = UDim2.new(0.00, 130.00, 0.00, 24.00)
dict.TextLabel_6.TextColor3 = Color3.new(1.00, 1.00, 1.00)
dict.TextLabel_6.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.TextLabel_6.Text = ""
dict.TextLabel_6.Selectable = false
dict.TextLabel_6.BackgroundTransparency = 0.5
dict.TextLabel_6.Position = UDim2.new(0.25, 18.00, 0.50, -1.00)
dict.TextLabel_6.Parent = dict.Container

dict.UICorner_5 = Instance.new("UICorner")
dict.UICorner_5.CornerRadius = UDim.new(0.00, 4.00)
dict.UICorner_5.Parent = dict.TextLabel_6

dict.UIStroke_5 = Instance.new("UIStroke")
dict.UIStroke_5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
dict.UIStroke_5.Color = Color3.new(0.54, 0.54, 0.58)
dict.UIStroke_5.Parent = dict.TextLabel_6

dict.Frame = Instance.new("Frame")
dict.Frame.AnchorPoint = Vector2.new(0.00, 0.50)
dict.Frame.Size = UDim2.new(1.00, 0.00, 0.00, 2.00)
dict.Frame.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.Frame.Position = UDim2.new(0.00, 0.00, 1.00, -1.00)
dict.Frame.BorderSizePixel = 0
dict.Frame.BackgroundColor3 = Color3.new(0.54, 0.54, 0.58)
dict.Frame.Parent = dict.TitleCard

dict.TextLabel_7 = Instance.new("TextBox")
dict.TextLabel_7.Name = "TextLabel"
dict.TextLabel_7.Active = false
dict.TextLabel_7.BorderSizePixel = 0
dict.TextLabel_7.BackgroundColor3 = Color3.new(0.23, 0.23, 0.23)
dict.TextLabel_7.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
dict.TextLabel_7.AnchorPoint = Vector2.new(0.50, 0.50)
dict.TextLabel_7.TextSize = 14
dict.TextLabel_7.Size = UDim2.new(0.50, -36.00, 1.00, -12.00)
dict.TextLabel_7.TextColor3 = Color3.new(1.00, 1.00, 1.00)
dict.TextLabel_7.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.TextLabel_7.Text = ""
dict.TextLabel_7.Selectable = false
dict.TextLabel_7.BackgroundTransparency = 0.5
dict.TextLabel_7.Position = UDim2.new(0.25, 18.00, 0.50, -1.00)
dict.TextLabel_7.Parent = dict.TitleCard

dict.UIStroke_6 = Instance.new("UIStroke")
dict.UIStroke_6.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
dict.UIStroke_6.Color = Color3.new(0.54, 0.54, 0.58)
dict.UIStroke_6.Parent = dict.TextLabel_7

dict.ImageLabel = Instance.new("ImageLabel")
dict.ImageLabel.BorderSizePixel = 0
dict.ImageLabel.BackgroundColor3 = Color3.new(1.00, 1.00, 1.00)
dict.ImageLabel.AnchorPoint = Vector2.new(1.00, 0.50)
dict.ImageLabel.Image = "rbxassetid://84390045199894"
dict.ImageLabel.Size = UDim2.new(0.00, 30.00, 0.00, 30.00)
dict.ImageLabel.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.ImageLabel.BackgroundTransparency = 1
dict.ImageLabel.Position = UDim2.new(0.00, -4.00, 0.50, 0.00)
dict.ImageLabel.Parent = dict.TextLabel_7

dict.UICorner_6 = Instance.new("UICorner")
dict.UICorner_6.CornerRadius = UDim.new(0.00, 4.00)
dict.UICorner_6.Parent = dict.TextLabel_7

dict.UIStroke_7 = Instance.new("UIStroke")
dict.UIStroke_7.Color = Color3.new(0.54, 0.54, 0.58)
dict.UIStroke_7.Thickness = 2
dict.UIStroke_7.Parent = dict.NodeList

dict.UICorner_7 = Instance.new("UICorner")
dict.UICorner_7.CornerRadius = UDim.new(0.00, 4.00)
dict.UICorner_7.Parent = dict.NodeList

dict.Frame_1 = Instance.new("Frame")
dict.Frame_1.Size = UDim2.new(1.00, 0.00, 1.00, 0.00)
dict.Frame_1.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.Frame_1.BorderSizePixel = 0
dict.Frame_1.ZIndex = 0
dict.Frame_1.BackgroundColor3 = Color3.new(0.22, 0.21, 0.31)
dict.Frame_1.Parent = dict.ScreenGui

dict.LoadGraph = Instance.new("ImageButton")
dict.LoadGraph.Name = "LoadGraph"
dict.LoadGraph.Active = false
dict.LoadGraph.BorderSizePixel = 0
dict.LoadGraph.BackgroundColor3 = Color3.new(0.18, 0.18, 0.36)
dict.LoadGraph.Selectable = false
dict.LoadGraph.AnchorPoint = Vector2.new(0.00, 1.00)
dict.LoadGraph.Size = UDim2.new(0.00, 144.00, 0.00, 24.00)
dict.LoadGraph.ClipsDescendants = true
dict.LoadGraph.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.LoadGraph.Position = UDim2.new(0.00, 312.00, 1.00, -24.00)
dict.LoadGraph.Parent = dict.Frame_1

dict.UICorner_8 = Instance.new("UICorner")
dict.UICorner_8.CornerRadius = UDim.new(0.00, 4.00)
dict.UICorner_8.Parent = dict.LoadGraph

dict.UIStroke_8 = Instance.new("UIStroke")
dict.UIStroke_8.Color = Color3.new(0.54, 0.54, 0.58)
dict.UIStroke_8.Thickness = 2
dict.UIStroke_8.Parent = dict.LoadGraph

dict.TextLabel_8 = Instance.new("TextLabel")
dict.TextLabel_8.BorderSizePixel = 0
dict.TextLabel_8.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
dict.TextLabel_8.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
dict.TextLabel_8.TextSize = 14
dict.TextLabel_8.Size = UDim2.new(1.00, 0.00, 1.00, 0.00)
dict.TextLabel_8.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.TextLabel_8.Text = "Load Spell Graph"
dict.TextLabel_8.TextColor3 = Color3.new(1.00, 1.00, 1.00)
dict.TextLabel_8.BackgroundTransparency = 1
dict.TextLabel_8.Position = UDim2.new(0.00, 0.00, 0.00, -1.00)
dict.TextLabel_8.Parent = dict.LoadGraph

dict.ImageLabel_1 = Instance.new("ImageLabel")
dict.ImageLabel_1.ZIndex = 0
dict.ImageLabel_1.BorderSizePixel = 0
dict.ImageLabel_1.ScaleType = Enum.ScaleType.Tile
dict.ImageLabel_1.BackgroundColor3 = Color3.new(1.00, 1.00, 1.00)
dict.ImageLabel_1.ImageTransparency = 0.949999988079071
dict.ImageLabel_1.Image = "rbxassetid://6372755229"
dict.ImageLabel_1.TileSize = UDim2.new(0.00, 192.00, 0.00, 192.00)
dict.ImageLabel_1.Size = UDim2.new(1.00, 0.00, 1.00, 0.00)
dict.ImageLabel_1.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.ImageLabel_1.BackgroundTransparency = 1
dict.ImageLabel_1.Parent = dict.Frame_1

dict.UIScale = Instance.new("UIScale")
dict.UIScale.Parent = dict.ImageLabel_1

dict.SaveGraph = Instance.new("ImageButton")
dict.SaveGraph.Name = "SaveGraph"
dict.SaveGraph.Active = false
dict.SaveGraph.BorderSizePixel = 0
dict.SaveGraph.BackgroundColor3 = Color3.new(0.18, 0.18, 0.36)
dict.SaveGraph.Selectable = false
dict.SaveGraph.AnchorPoint = Vector2.new(0.00, 1.00)
dict.SaveGraph.Size = UDim2.new(0.00, 144.00, 0.00, 24.00)
dict.SaveGraph.ClipsDescendants = true
dict.SaveGraph.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.SaveGraph.Position = UDim2.new(0.00, 144.00, 1.00, -24.00)
dict.SaveGraph.Parent = dict.Frame_1

dict.UIStroke_9 = Instance.new("UIStroke")
dict.UIStroke_9.Color = Color3.new(0.54, 0.54, 0.58)
dict.UIStroke_9.Thickness = 2
dict.UIStroke_9.Parent = dict.SaveGraph

dict.TextLabel_9 = Instance.new("TextLabel")
dict.TextLabel_9.BorderSizePixel = 0
dict.TextLabel_9.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
dict.TextLabel_9.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
dict.TextLabel_9.TextSize = 14
dict.TextLabel_9.Size = UDim2.new(1.00, 0.00, 1.00, 0.00)
dict.TextLabel_9.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.TextLabel_9.Text = "Save Spell Graph"
dict.TextLabel_9.TextColor3 = Color3.new(1.00, 1.00, 1.00)
dict.TextLabel_9.BackgroundTransparency = 1
dict.TextLabel_9.Position = UDim2.new(0.00, 0.00, 0.00, -1.00)
dict.TextLabel_9.Parent = dict.SaveGraph

dict.UICorner_9 = Instance.new("UICorner")
dict.UICorner_9.CornerRadius = UDim.new(0.00, 4.00)
dict.UICorner_9.Parent = dict.SaveGraph

dict.NewNode = Instance.new("ImageButton")
dict.NewNode.Name = "NewNode"
dict.NewNode.Active = false
dict.NewNode.BorderSizePixel = 0
dict.NewNode.BackgroundColor3 = Color3.new(0.18, 0.18, 0.36)
dict.NewNode.Selectable = false
dict.NewNode.AnchorPoint = Vector2.new(0.00, 1.00)
dict.NewNode.Size = UDim2.new(0.00, 96.00, 0.00, 24.00)
dict.NewNode.ClipsDescendants = true
dict.NewNode.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.NewNode.Position = UDim2.new(0.00, 24.00, 1.00, -24.00)
dict.NewNode.Parent = dict.Frame_1

dict.UIStroke_10 = Instance.new("UIStroke")
dict.UIStroke_10.Color = Color3.new(0.54, 0.54, 0.58)
dict.UIStroke_10.Thickness = 2
dict.UIStroke_10.Parent = dict.NewNode

dict.UICorner_10 = Instance.new("UICorner")
dict.UICorner_10.CornerRadius = UDim.new(0.00, 4.00)
dict.UICorner_10.Parent = dict.NewNode

dict.TextLabel_10 = Instance.new("TextLabel")
dict.TextLabel_10.BorderSizePixel = 0
dict.TextLabel_10.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
dict.TextLabel_10.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
dict.TextLabel_10.TextSize = 14
dict.TextLabel_10.Size = UDim2.new(1.00, 0.00, 1.00, 0.00)
dict.TextLabel_10.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.TextLabel_10.Text = "New Node"
dict.TextLabel_10.TextColor3 = Color3.new(1.00, 1.00, 1.00)
dict.TextLabel_10.BackgroundTransparency = 1
dict.TextLabel_10.Position = UDim2.new(0.00, 0.00, 0.00, -1.00)
dict.TextLabel_10.Parent = dict.NewNode

dict.Viewport = Instance.new("ViewportFrame")
dict.Viewport.Name = "Viewport"
dict.Viewport.ZIndex = 2
dict.Viewport.BorderSizePixel = 0
dict.Viewport.BackgroundColor3 = Color3.new(0.13, 0.13, 0.13)
dict.Viewport.LightColor = Color3.new(1.00, 1.00, 1.00)
dict.Viewport.AnchorPoint = Vector2.new(1.00, 0.50)
dict.Viewport.Size = UDim2.new(0.50, 0.00, 1.00, 0.00)
dict.Viewport.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.Viewport.Ambient = Color3.new(0.37, 0.37, 0.37)
dict.Viewport.Position = UDim2.new(1.00, 0.00, 0.50, 0.00)
dict.Viewport.Parent = dict.ScreenGui

dict.Container_1 = Instance.new("Frame")
dict.Container_1.Name = "Container"
dict.Container_1.ClipsDescendants = true
dict.Container_1.Size = UDim2.new(1.00, 0.00, 1.00, 0.00)
dict.Container_1.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.Container_1.BorderSizePixel = 0
dict.Container_1.BackgroundTransparency = 1
dict.Container_1.BackgroundColor3 = Color3.new(1.00, 1.00, 1.00)
dict.Container_1.Parent = dict.Viewport

dict.Execute = Instance.new("ImageButton")
dict.Execute.Name = "Execute"
dict.Execute.Active = false
dict.Execute.BorderSizePixel = 0
dict.Execute.BackgroundColor3 = Color3.new(0.18, 0.18, 0.36)
dict.Execute.Selectable = false
dict.Execute.AnchorPoint = Vector2.new(1.00, 0.00)
dict.Execute.Size = UDim2.new(0.00, 120.00, 0.00, 24.00)
dict.Execute.ClipsDescendants = true
dict.Execute.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.Execute.Position = UDim2.new(1.00, -220.00, 0.00, 24.00)
dict.Execute.Parent = dict.Container_1

dict.UICorner_11 = Instance.new("UICorner")
dict.UICorner_11.CornerRadius = UDim.new(0.00, 4.00)
dict.UICorner_11.Parent = dict.Execute

dict.TextLabel_11 = Instance.new("TextLabel")
dict.TextLabel_11.BorderSizePixel = 0
dict.TextLabel_11.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
dict.TextLabel_11.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
dict.TextLabel_11.TextSize = 14
dict.TextLabel_11.Size = UDim2.new(1.00, 0.00, 1.00, 0.00)
dict.TextLabel_11.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.TextLabel_11.Text = "Execute Spell"
dict.TextLabel_11.TextColor3 = Color3.new(1.00, 1.00, 1.00)
dict.TextLabel_11.BackgroundTransparency = 1
dict.TextLabel_11.Position = UDim2.new(0.00, 0.00, 0.00, -1.00)
dict.TextLabel_11.Parent = dict.Execute

dict.UIStroke_11 = Instance.new("UIStroke")
dict.UIStroke_11.Color = Color3.new(0.54, 0.54, 0.58)
dict.UIStroke_11.Thickness = 2
dict.UIStroke_11.Parent = dict.Execute

dict.ChangeFrame = Instance.new("ImageButton")
dict.ChangeFrame.Name = "ChangeFrame"
dict.ChangeFrame.Active = false
dict.ChangeFrame.BorderSizePixel = 0
dict.ChangeFrame.BackgroundColor3 = Color3.new(0.18, 0.18, 0.36)
dict.ChangeFrame.Selectable = false
dict.ChangeFrame.AnchorPoint = Vector2.new(1.00, 0.00)
dict.ChangeFrame.Size = UDim2.new(0.00, 168.00, 0.00, 24.00)
dict.ChangeFrame.ClipsDescendants = true
dict.ChangeFrame.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.ChangeFrame.Position = UDim2.new(1.00, -24.00, 0.00, 24.00)
dict.ChangeFrame.Parent = dict.Container_1

dict.UIStroke_12 = Instance.new("UIStroke")
dict.UIStroke_12.Color = Color3.new(0.54, 0.54, 0.58)
dict.UIStroke_12.Thickness = 2
dict.UIStroke_12.Parent = dict.ChangeFrame

dict.TextLabel_12 = Instance.new("TextLabel")
dict.TextLabel_12.BorderSizePixel = 0
dict.TextLabel_12.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
dict.TextLabel_12.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
dict.TextLabel_12.TextSize = 14
dict.TextLabel_12.Size = UDim2.new(1.00, 0.00, 1.00, 0.00)
dict.TextLabel_12.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.TextLabel_12.Text = "Test Frame: Default"
dict.TextLabel_12.TextColor3 = Color3.new(1.00, 1.00, 1.00)
dict.TextLabel_12.BackgroundTransparency = 1
dict.TextLabel_12.Position = UDim2.new(0.00, 0.00, 0.00, -1.00)
dict.TextLabel_12.Parent = dict.ChangeFrame

dict.UICorner_12 = Instance.new("UICorner")
dict.UICorner_12.CornerRadius = UDim.new(0.00, 4.00)
dict.UICorner_12.Parent = dict.ChangeFrame

dict.WorldModel = Instance.new("WorldModel")
dict.WorldModel.Parent = dict.Viewport

dict.Spell = Instance.new("Folder")
dict.Spell.Name = "Spell"
dict.Spell.Parent = dict.WorldModel

dict.Caster = Instance.new("Model")
dict.Caster.Name = "Caster"
dict.Caster.Parent = dict.WorldModel

dict.Right_Arm = Instance.new("Part")
dict.Right_Arm.Name = "Right Arm"
dict.Right_Arm.Color = Color3.new(0.50, 0.50, 0.50)
dict.Right_Arm.Size = Vector3.new(1.00, 2.00, 1.00)
dict.Right_Arm.CanCollide = false
dict.Right_Arm.BrickColor = BrickColor.new("Sand green")
dict.Right_Arm.Position = Vector3.new(1.50, 3.00, 0.00)
dict.Right_Arm.CFrame = CFrame.new(1.50, 3.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.Right_Arm.Parent = dict.Caster

dict.RightShoulderAttachment = Instance.new("Attachment")
dict.RightShoulderAttachment.Name = "RightShoulderAttachment"
dict.RightShoulderAttachment.CFrame = CFrame.new(0.00, 1.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.RightShoulderAttachment.Position = Vector3.new(0.00, 1.00, 0.00)
dict.RightShoulderAttachment.WorldCFrame = CFrame.new(1.50, 4.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.RightShoulderAttachment.WorldPosition = Vector3.new(1.50, 4.00, 0.00)
dict.RightShoulderAttachment.Parent = dict.Right_Arm

dict.RightGripAttachment = Instance.new("Attachment")
dict.RightGripAttachment.Name = "RightGripAttachment"
dict.RightGripAttachment.CFrame = CFrame.new(0.00, -1.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.RightGripAttachment.Position = Vector3.new(0.00, -1.00, 0.00)
dict.RightGripAttachment.WorldCFrame = CFrame.new(1.50, 2.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.RightGripAttachment.WorldPosition = Vector3.new(1.50, 2.00, 0.00)
dict.RightGripAttachment.Parent = dict.Right_Arm

dict.Animate = Instance.new("LocalScript")
dict.Animate.Name = "Animate"
dict.Animate.Parent = dict.Caster
dict.walk = Instance.new("StringValue")
dict.walk.Name = "walk"
dict.walk.Parent = dict.Animate

dict.WalkAnim = Instance.new("Animation")
dict.WalkAnim.Name = "WalkAnim"
dict.WalkAnim.AnimationId = "http://www.roblox.com/asset/?id=180426354"
dict.WalkAnim.Parent = dict.walk

dict.sit = Instance.new("StringValue")
dict.sit.Name = "sit"
dict.sit.Parent = dict.Animate

dict.SitAnim = Instance.new("Animation")
dict.SitAnim.Name = "SitAnim"
dict.SitAnim.AnimationId = "http://www.roblox.com/asset/?id=178130996"
dict.SitAnim.Parent = dict.sit

dict.toolnone = Instance.new("StringValue")
dict.toolnone.Name = "toolnone"
dict.toolnone.Parent = dict.Animate

dict.ToolNoneAnim = Instance.new("Animation")
dict.ToolNoneAnim.Name = "ToolNoneAnim"
dict.ToolNoneAnim.AnimationId = "http://www.roblox.com/asset/?id=182393478"
dict.ToolNoneAnim.Parent = dict.toolnone

dict.run = Instance.new("StringValue")
dict.run.Name = "run"
dict.run.Parent = dict.Animate

dict.RunAnim = Instance.new("Animation")
dict.RunAnim.Name = "RunAnim"
dict.RunAnim.AnimationId = "http://www.roblox.com/asset/?id=180426354"
dict.RunAnim.Parent = dict.run

dict.ScaleDampeningPercent = Instance.new("NumberValue")
dict.ScaleDampeningPercent.Name = "ScaleDampeningPercent"
dict.ScaleDampeningPercent.Value = 1
dict.ScaleDampeningPercent.Parent = dict.Animate

dict.fall = Instance.new("StringValue")
dict.fall.Name = "fall"
dict.fall.Parent = dict.Animate

dict.FallAnim = Instance.new("Animation")
dict.FallAnim.Name = "FallAnim"
dict.FallAnim.AnimationId = "http://www.roblox.com/asset/?id=180436148"
dict.FallAnim.Parent = dict.fall

dict.PlayEmote = Instance.new("BindableFunction")
dict.PlayEmote.Name = "PlayEmote"
dict.PlayEmote.Parent = dict.Animate

dict.jump = Instance.new("StringValue")
dict.jump.Name = "jump"
dict.jump.Parent = dict.Animate

dict.JumpAnim = Instance.new("Animation")
dict.JumpAnim.Name = "JumpAnim"
dict.JumpAnim.AnimationId = "http://www.roblox.com/asset/?id=125750702"
dict.JumpAnim.Parent = dict.jump

dict.climb = Instance.new("StringValue")
dict.climb.Name = "climb"
dict.climb.Parent = dict.Animate

dict.ClimbAnim = Instance.new("Animation")
dict.ClimbAnim.Name = "ClimbAnim"
dict.ClimbAnim.AnimationId = "http://www.roblox.com/asset/?id=180436334"
dict.ClimbAnim.Parent = dict.climb

dict.idle = Instance.new("StringValue")
dict.idle.Name = "idle"
dict.idle.Parent = dict.Animate

dict.Animation2 = Instance.new("Animation")
dict.Animation2.Name = "Animation2"
dict.Animation2.AnimationId = "http://www.roblox.com/asset/?id=180435792"
dict.Animation2.Parent = dict.idle

dict.Weight = Instance.new("NumberValue")
dict.Weight.Name = "Weight"
dict.Weight.Value = 1
dict.Weight.Parent = dict.Animation2

dict.Animation1 = Instance.new("Animation")
dict.Animation1.Name = "Animation1"
dict.Animation1.AnimationId = "http://www.roblox.com/asset/?id=180435571"
dict.Animation1.Parent = dict.idle

dict.Weight_1 = Instance.new("NumberValue")
dict.Weight_1.Name = "Weight"
dict.Weight_1.Value = 9
dict.Weight_1.Parent = dict.Animation1

dict.Right_Leg = Instance.new("Part")
dict.Right_Leg.Name = "Right Leg"
dict.Right_Leg.Color = Color3.new(0.50, 0.50, 0.50)
dict.Right_Leg.Size = Vector3.new(1.00, 2.00, 1.00)
dict.Right_Leg.BottomSurface = Enum.SurfaceType.Smooth
dict.Right_Leg.CanCollide = false
dict.Right_Leg.BrickColor = BrickColor.new("Sand green")
dict.Right_Leg.Position = Vector3.new(0.50, 1.00, 0.00)
dict.Right_Leg.CFrame = CFrame.new(0.50, 1.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.Right_Leg.Parent = dict.Caster

dict.RightFootAttachment = Instance.new("Attachment")
dict.RightFootAttachment.Name = "RightFootAttachment"
dict.RightFootAttachment.CFrame = CFrame.new(0.00, -1.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.RightFootAttachment.Position = Vector3.new(0.00, -1.00, 0.00)
dict.RightFootAttachment.WorldCFrame = CFrame.new(0.50, 0.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.RightFootAttachment.WorldPosition = Vector3.new(0.50, 0.00, 0.00)
dict.RightFootAttachment.Parent = dict.Right_Leg

dict.Humanoid = Instance.new("Humanoid")
dict.Humanoid.Parent = dict.Caster

dict.Animator = Instance.new("Animator")
dict.Animator.Parent = dict.Humanoid

dict.HumanoidDescription = Instance.new("HumanoidDescription")
dict.HumanoidDescription.ProportionScale = 0
dict.HumanoidDescription.RightArmColor = Color3.new(0.50, 0.50, 0.50)
dict.HumanoidDescription.TorsoColor = Color3.new(0.50, 0.50, 0.50)
dict.HumanoidDescription.RightLegColor = Color3.new(0.50, 0.50, 0.50)
dict.HumanoidDescription.LeftLegColor = Color3.new(0.50, 0.50, 0.50)
dict.HumanoidDescription.BodyTypeScale = 0
dict.HumanoidDescription.LeftArmColor = Color3.new(0.50, 0.50, 0.50)
dict.HumanoidDescription.HeadColor = Color3.new(0.50, 0.50, 0.50)
dict.HumanoidDescription.Parent = dict.Humanoid

dict.BodyPartDescription = Instance.new("BodyPartDescription")
dict.BodyPartDescription.Color = Color3.new(0.50, 0.50, 0.50)
dict.BodyPartDescription.BodyPart = Enum.BodyPart.LeftLeg
dict.BodyPartDescription.Parent = dict.HumanoidDescription

dict.BodyPartDescription_1 = Instance.new("BodyPartDescription")
dict.BodyPartDescription_1.Color = Color3.new(0.50, 0.50, 0.50)
dict.BodyPartDescription_1.BodyPart = Enum.BodyPart.RightArm
dict.BodyPartDescription_1.Parent = dict.HumanoidDescription

dict.BodyPartDescription_2 = Instance.new("BodyPartDescription")
dict.BodyPartDescription_2.Color = Color3.new(0.50, 0.50, 0.50)
dict.BodyPartDescription_2.BodyPart = Enum.BodyPart.LeftArm
dict.BodyPartDescription_2.Parent = dict.HumanoidDescription

dict.BodyPartDescription_3 = Instance.new("BodyPartDescription")
dict.BodyPartDescription_3.Color = Color3.new(0.50, 0.50, 0.50)
dict.BodyPartDescription_3.Parent = dict.HumanoidDescription

dict.BodyPartDescription_4 = Instance.new("BodyPartDescription")
dict.BodyPartDescription_4.Color = Color3.new(0.50, 0.50, 0.50)
dict.BodyPartDescription_4.BodyPart = Enum.BodyPart.RightLeg
dict.BodyPartDescription_4.Parent = dict.HumanoidDescription

dict.BodyPartDescription_5 = Instance.new("BodyPartDescription")
dict.BodyPartDescription_5.Color = Color3.new(0.50, 0.50, 0.50)
dict.BodyPartDescription_5.BodyPart = Enum.BodyPart.Torso
dict.BodyPartDescription_5.Parent = dict.HumanoidDescription

dict.HumanoidRootPart = Instance.new("Part")
dict.HumanoidRootPart.Name = "HumanoidRootPart"
dict.HumanoidRootPart.TopSurface = Enum.SurfaceType.Smooth
dict.HumanoidRootPart.Size = Vector3.new(2.00, 2.00, 1.00)
dict.HumanoidRootPart.BottomSurface = Enum.SurfaceType.Smooth
dict.HumanoidRootPart.CanCollide = false
dict.HumanoidRootPart.Transparency = 1
dict.HumanoidRootPart.BrickColor = BrickColor.new("Medium stone grey")
dict.HumanoidRootPart.Position = Vector3.new(0.00, 3.00, 0.00)
dict.HumanoidRootPart.CFrame = CFrame.new(0.00, 3.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.HumanoidRootPart.Parent = dict.Caster

dict.RootAttachment = Instance.new("Attachment")
dict.RootAttachment.Name = "RootAttachment"
dict.RootAttachment.WorldCFrame = CFrame.new(0.00, 3.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.RootAttachment.WorldPosition = Vector3.new(0.00, 3.00, 0.00)
dict.RootAttachment.Parent = dict.HumanoidRootPart

dict.RootJoint = Instance.new("Motor6D")
dict.RootJoint.Name = "RootJoint"
dict.RootJoint.MaxVelocity = 0.10000000149011612
dict.RootJoint.C1 = CFrame.new(0.00, 0.00, 0.00) * CFrame.Angles(-0.00, -1.00, 0.00)
dict.RootJoint.C0 = CFrame.new(0.00, 0.00, 0.00) * CFrame.Angles(-0.00, -1.00, 0.00)
dict.RootJoint.Part0 = dict.HumanoidRootPart
dict.RootJoint.Parent = dict.HumanoidRootPart

dict.Torso = Instance.new("Part")
dict.Torso.Name = "Torso"
dict.Torso.Color = Color3.new(0.50, 0.50, 0.50)
dict.Torso.RightSurface = Enum.SurfaceType.Weld
dict.Torso.Size = Vector3.new(2.00, 2.00, 1.00)
dict.Torso.LeftSurface = Enum.SurfaceType.Weld
dict.Torso.BrickColor = BrickColor.new("Sand green")
dict.Torso.Position = Vector3.new(0.00, 3.00, 0.00)
dict.Torso.CFrame = CFrame.new(0.00, 3.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.Torso.Parent = dict.Caster
dict.RootJoint.Part1 = dict.Torso

dict.roblox = Instance.new("Decal")
dict.roblox.Name = "roblox"
dict.roblox.Parent = dict.Torso

dict.Right_Hip = Instance.new("Motor6D")
dict.Right_Hip.Name = "Right Hip"
dict.Right_Hip.MaxVelocity = 0.10000000149011612
dict.Right_Hip.C1 = CFrame.new(0.50, 1.00, 0.00) * CFrame.Angles(-1.00, 0.00, -0.00)
dict.Right_Hip.C0 = CFrame.new(1.00, -1.00, 0.00) * CFrame.Angles(-1.00, 0.00, -0.00)
dict.Right_Hip.Part1 = dict.Right_Leg
dict.Right_Hip.Part0 = dict.Torso
dict.Right_Hip.Parent = dict.Torso

dict.BodyBackAttachment = Instance.new("Attachment")
dict.BodyBackAttachment.Name = "BodyBackAttachment"
dict.BodyBackAttachment.CFrame = CFrame.new(0.00, 0.00, 0.50) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.BodyBackAttachment.Position = Vector3.new(0.00, 0.00, 0.50)
dict.BodyBackAttachment.WorldCFrame = CFrame.new(0.00, 3.00, 0.50) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.BodyBackAttachment.WorldPosition = Vector3.new(0.00, 3.00, 0.50)
dict.BodyBackAttachment.Parent = dict.Torso

dict.BodyFrontAttachment = Instance.new("Attachment")
dict.BodyFrontAttachment.Name = "BodyFrontAttachment"
dict.BodyFrontAttachment.CFrame = CFrame.new(0.00, 0.00, -0.50) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.BodyFrontAttachment.Position = Vector3.new(0.00, 0.00, -0.50)
dict.BodyFrontAttachment.WorldCFrame = CFrame.new(0.00, 3.00, -0.50) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.BodyFrontAttachment.WorldPosition = Vector3.new(0.00, 3.00, -0.50)
dict.BodyFrontAttachment.Parent = dict.Torso

dict.RightCollarAttachment = Instance.new("Attachment")
dict.RightCollarAttachment.Name = "RightCollarAttachment"
dict.RightCollarAttachment.CFrame = CFrame.new(1.00, 1.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.RightCollarAttachment.Position = Vector3.new(1.00, 1.00, 0.00)
dict.RightCollarAttachment.WorldCFrame = CFrame.new(1.00, 4.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.RightCollarAttachment.WorldPosition = Vector3.new(1.00, 4.00, 0.00)
dict.RightCollarAttachment.Parent = dict.Torso

dict.WaistBackAttachment = Instance.new("Attachment")
dict.WaistBackAttachment.Name = "WaistBackAttachment"
dict.WaistBackAttachment.CFrame = CFrame.new(0.00, -1.00, 0.50) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.WaistBackAttachment.Position = Vector3.new(0.00, -1.00, 0.50)
dict.WaistBackAttachment.WorldCFrame = CFrame.new(0.00, 2.00, 0.50) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.WaistBackAttachment.WorldPosition = Vector3.new(0.00, 2.00, 0.50)
dict.WaistBackAttachment.Parent = dict.Torso

dict.Left_Shoulder = Instance.new("Motor6D")
dict.Left_Shoulder.Name = "Left Shoulder"
dict.Left_Shoulder.MaxVelocity = 0.10000000149011612
dict.Left_Shoulder.C1 = CFrame.new(0.50, 0.50, 0.00) * CFrame.Angles(1.00, -0.00, -0.00)
dict.Left_Shoulder.C0 = CFrame.new(-1.00, 0.50, 0.00) * CFrame.Angles(1.00, -0.00, -0.00)
dict.Left_Shoulder.Part0 = dict.Torso
dict.Left_Shoulder.Parent = dict.Torso

dict.Left_Hip = Instance.new("Motor6D")
dict.Left_Hip.Name = "Left Hip"
dict.Left_Hip.MaxVelocity = 0.10000000149011612
dict.Left_Hip.C1 = CFrame.new(-0.50, 1.00, 0.00) * CFrame.Angles(1.00, -0.00, -0.00)
dict.Left_Hip.C0 = CFrame.new(-1.00, -1.00, 0.00) * CFrame.Angles(1.00, -0.00, -0.00)
dict.Left_Hip.Part0 = dict.Torso
dict.Left_Hip.Parent = dict.Torso

dict.Right_Shoulder = Instance.new("Motor6D")
dict.Right_Shoulder.Name = "Right Shoulder"
dict.Right_Shoulder.MaxVelocity = 0.10000000149011612
dict.Right_Shoulder.C1 = CFrame.new(-0.50, 0.50, 0.00) * CFrame.Angles(-1.00, 0.00, -0.00)
dict.Right_Shoulder.C0 = CFrame.new(1.00, 0.50, 0.00) * CFrame.Angles(-1.00, 0.00, -0.00)
dict.Right_Shoulder.Part1 = dict.Right_Arm
dict.Right_Shoulder.Part0 = dict.Torso
dict.Right_Shoulder.Parent = dict.Torso

dict.LeftCollarAttachment = Instance.new("Attachment")
dict.LeftCollarAttachment.Name = "LeftCollarAttachment"
dict.LeftCollarAttachment.CFrame = CFrame.new(-1.00, 1.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.LeftCollarAttachment.Position = Vector3.new(-1.00, 1.00, 0.00)
dict.LeftCollarAttachment.WorldCFrame = CFrame.new(-1.00, 4.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.LeftCollarAttachment.WorldPosition = Vector3.new(-1.00, 4.00, 0.00)
dict.LeftCollarAttachment.Parent = dict.Torso

dict.WaistCenterAttachment = Instance.new("Attachment")
dict.WaistCenterAttachment.Name = "WaistCenterAttachment"
dict.WaistCenterAttachment.CFrame = CFrame.new(0.00, -1.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.WaistCenterAttachment.Position = Vector3.new(0.00, -1.00, 0.00)
dict.WaistCenterAttachment.WorldCFrame = CFrame.new(0.00, 2.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.WaistCenterAttachment.WorldPosition = Vector3.new(0.00, 2.00, 0.00)
dict.WaistCenterAttachment.Parent = dict.Torso

dict.WaistFrontAttachment = Instance.new("Attachment")
dict.WaistFrontAttachment.Name = "WaistFrontAttachment"
dict.WaistFrontAttachment.CFrame = CFrame.new(0.00, -1.00, -0.50) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.WaistFrontAttachment.Position = Vector3.new(0.00, -1.00, -0.50)
dict.WaistFrontAttachment.WorldCFrame = CFrame.new(0.00, 2.00, -0.50) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.WaistFrontAttachment.WorldPosition = Vector3.new(0.00, 2.00, -0.50)
dict.WaistFrontAttachment.Parent = dict.Torso

dict.Neck = Instance.new("Motor6D")
dict.Neck.Name = "Neck"
dict.Neck.MaxVelocity = 0.10000000149011612
dict.Neck.C1 = CFrame.new(0.00, -0.50, 0.00) * CFrame.Angles(-0.00, -1.00, 0.00)
dict.Neck.C0 = CFrame.new(0.00, 1.00, 0.00) * CFrame.Angles(-0.00, -1.00, 0.00)
dict.Neck.Part0 = dict.Torso
dict.Neck.Parent = dict.Torso

dict.NeckAttachment = Instance.new("Attachment")
dict.NeckAttachment.Name = "NeckAttachment"
dict.NeckAttachment.CFrame = CFrame.new(0.00, 1.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.NeckAttachment.Position = Vector3.new(0.00, 1.00, 0.00)
dict.NeckAttachment.WorldCFrame = CFrame.new(0.00, 4.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.NeckAttachment.WorldPosition = Vector3.new(0.00, 4.00, 0.00)
dict.NeckAttachment.Parent = dict.Torso

dict.Left_Arm = Instance.new("Part")
dict.Left_Arm.Name = "Left Arm"
dict.Left_Arm.Color = Color3.new(0.50, 0.50, 0.50)
dict.Left_Arm.Size = Vector3.new(1.00, 2.00, 1.00)
dict.Left_Arm.CanCollide = false
dict.Left_Arm.BrickColor = BrickColor.new("Sand green")
dict.Left_Arm.Position = Vector3.new(-1.50, 3.00, 0.00)
dict.Left_Arm.CFrame = CFrame.new(-1.50, 3.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.Left_Arm.Parent = dict.Caster

dict.LeftGripAttachment = Instance.new("Attachment")
dict.LeftGripAttachment.Name = "LeftGripAttachment"
dict.LeftGripAttachment.CFrame = CFrame.new(0.00, -1.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.LeftGripAttachment.Position = Vector3.new(0.00, -1.00, 0.00)
dict.LeftGripAttachment.WorldCFrame = CFrame.new(-1.50, 2.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.LeftGripAttachment.WorldPosition = Vector3.new(-1.50, 2.00, 0.00)
dict.LeftGripAttachment.Parent = dict.Left_Arm

dict.LeftShoulderAttachment = Instance.new("Attachment")
dict.LeftShoulderAttachment.Name = "LeftShoulderAttachment"
dict.LeftShoulderAttachment.CFrame = CFrame.new(0.00, 1.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.LeftShoulderAttachment.Position = Vector3.new(0.00, 1.00, 0.00)
dict.LeftShoulderAttachment.WorldCFrame = CFrame.new(-1.50, 4.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.LeftShoulderAttachment.WorldPosition = Vector3.new(-1.50, 4.00, 0.00)
dict.LeftShoulderAttachment.Parent = dict.Left_Arm
dict.Left_Shoulder.Part1 = dict.Left_Arm

dict.Head = Instance.new("Part")
dict.Head.Name = "Head"
dict.Head.TopSurface = Enum.SurfaceType.Smooth
dict.Head.Color = Color3.new(0.50, 0.50, 0.50)
dict.Head.PivotOffset = CFrame.new(0.00, -4.50, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.Head.Size = Vector3.new(2.00, 1.00, 1.00)
dict.Head.BrickColor = BrickColor.new("Sand green")
dict.Head.Position = Vector3.new(0.00, 4.50, 0.00)
dict.Head.CFrame = CFrame.new(0.00, 4.50, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.Head.Parent = dict.Caster
dict.Caster.PrimaryPart = dict.Head

dict.face = Instance.new("Decal")
dict.face.Name = "face"
dict.face.Texture = "rbxasset://textures/face.png"
dict.face.Parent = dict.Head

dict.Mesh = Instance.new("SpecialMesh")
dict.Mesh.Name = "Mesh"
dict.Mesh.Scale = Vector3.new(1.25, 1.25, 1.25)
dict.Mesh.Parent = dict.Head

dict.FaceCenterAttachment = Instance.new("Attachment")
dict.FaceCenterAttachment.Name = "FaceCenterAttachment"
dict.FaceCenterAttachment.WorldCFrame = CFrame.new(0.00, 4.50, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.FaceCenterAttachment.WorldPosition = Vector3.new(0.00, 4.50, 0.00)
dict.FaceCenterAttachment.Parent = dict.Head

dict.HatAttachment = Instance.new("Attachment")
dict.HatAttachment.Name = "HatAttachment"
dict.HatAttachment.CFrame = CFrame.new(0.00, 0.60, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.HatAttachment.Position = Vector3.new(0.00, 0.60, 0.00)
dict.HatAttachment.WorldCFrame = CFrame.new(0.00, 5.10, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.HatAttachment.WorldPosition = Vector3.new(0.00, 5.10, 0.00)
dict.HatAttachment.Parent = dict.Head
dict.FaceFrontAttachment = Instance.new("Attachment")
dict.FaceFrontAttachment.Name = "FaceFrontAttachment"
dict.FaceFrontAttachment.CFrame = CFrame.new(0.00, 0.00, -0.60) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.FaceFrontAttachment.Position = Vector3.new(0.00, 0.00, -0.60)
dict.FaceFrontAttachment.WorldCFrame = CFrame.new(0.00, 4.50, -0.60) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.FaceFrontAttachment.WorldPosition = Vector3.new(0.00, 4.50, -0.60)
dict.FaceFrontAttachment.Parent = dict.Head

dict.HairAttachment = Instance.new("Attachment")
dict.HairAttachment.Name = "HairAttachment"
dict.HairAttachment.CFrame = CFrame.new(0.00, 0.60, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.HairAttachment.Position = Vector3.new(0.00, 0.60, 0.00)
dict.HairAttachment.WorldCFrame = CFrame.new(0.00, 5.10, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.HairAttachment.WorldPosition = Vector3.new(0.00, 5.10, 0.00)
dict.HairAttachment.Parent = dict.Head
dict.Neck.Part1 = dict.Head

dict.Left_Leg = Instance.new("Part")
dict.Left_Leg.Name = "Left Leg"
dict.Left_Leg.Color = Color3.new(0.50, 0.50, 0.50)
dict.Left_Leg.Size = Vector3.new(1.00, 2.00, 1.00)
dict.Left_Leg.BottomSurface = Enum.SurfaceType.Smooth
dict.Left_Leg.CanCollide = false
dict.Left_Leg.BrickColor = BrickColor.new("Sand green")
dict.Left_Leg.Position = Vector3.new(-0.50, 1.00, 0.00)
dict.Left_Leg.CFrame = CFrame.new(-0.50, 1.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.Left_Leg.Parent = dict.Caster

dict.LeftFootAttachment = Instance.new("Attachment")
dict.LeftFootAttachment.Name = "LeftFootAttachment"
dict.LeftFootAttachment.CFrame = CFrame.new(0.00, -1.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.LeftFootAttachment.Position = Vector3.new(0.00, -1.00, 0.00)
dict.LeftFootAttachment.WorldCFrame = CFrame.new(-0.50, 0.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.LeftFootAttachment.WorldPosition = Vector3.new(-0.50, 0.00, 0.00)
dict.LeftFootAttachment.Parent = dict.Left_Leg
dict.Left_Hip.Part1 = dict.Left_Leg

dict.Body_Colors = Instance.new("BodyColors")
dict.Body_Colors.Name = "Body Colors"
dict.Body_Colors.LeftArmColor3 = Color3.new(0.50, 0.50, 0.50)
dict.Body_Colors.RightLegColor = BrickColor.new("Silver flip/flop")
dict.Body_Colors.LeftLegColor = BrickColor.new("Silver flip/flop")
dict.Body_Colors.HeadColor3 = Color3.new(0.50, 0.50, 0.50)
dict.Body_Colors.HeadColor = BrickColor.new("Silver flip/flop")
dict.Body_Colors.TorsoColor = BrickColor.new("Silver flip/flop")
dict.Body_Colors.LeftArmColor = BrickColor.new("Silver flip/flop")
dict.Body_Colors.LeftLegColor3 = Color3.new(0.50, 0.50, 0.50)
dict.Body_Colors.RightArmColor3 = Color3.new(0.50, 0.50, 0.50)
dict.Body_Colors.RightLegColor3 = Color3.new(0.50, 0.50, 0.50)
dict.Body_Colors.RightArmColor = BrickColor.new("Silver flip/flop")
dict.Body_Colors.TorsoColor3 = Color3.new(0.50, 0.50, 0.50)
dict.Body_Colors.Parent = dict.Caster

dict.Enemies = Instance.new("Folder")
dict.Enemies.Name = "Enemies"
dict.Enemies.Parent = dict.WorldModel

dict.World = Instance.new("Folder")
dict.World.Name = "World"
dict.World.Parent = dict.WorldModel

dict.Fog = Instance.new("Model")
dict.Fog.Name = "Fog"
dict.Fog.Parent = dict.World

dict.Fog20 = Instance.new("MeshPart")
dict.Fog20.Name = "Fog20"
dict.Fog20.Transparency = 0.10833333432674408
dict.Fog20.Color = Color3.new(0.07, 0.07, 0.07)
dict.Fog20.Material = Enum.Material.SmoothPlastic
dict.Fog20.Size = Vector3.new(435.00, 435.00, 435.00)
dict.Fog20.BrickColor = BrickColor.new("Really black")
dict.Fog20.Parent = dict.Fog

dict.Fog17 = Instance.new("MeshPart")
dict.Fog17.Name = "Fog17"
dict.Fog17.Transparency = 0.23333333432674408
dict.Fog17.Color = Color3.new(0.07, 0.07, 0.07)
dict.Fog17.Material = Enum.Material.SmoothPlastic
dict.Fog17.Size = Vector3.new(390.00, 390.00, 390.00)
dict.Fog17.BrickColor = BrickColor.new("Really black")
dict.Fog17.Parent = dict.Fog

dict.Fog2 = Instance.new("MeshPart")
dict.Fog2.Name = "Fog2"
dict.Fog2.Transparency = 0.8583333492279053
dict.Fog2.Color = Color3.new(0.07, 0.07, 0.07)
dict.Fog2.Material = Enum.Material.SmoothPlastic
dict.Fog2.Size = Vector3.new(165.00, 165.00, 165.00)
dict.Fog2.BrickColor = BrickColor.new("Really black")
dict.Fog2.Parent = dict.Fog

dict.Fog11 = Instance.new("MeshPart")
dict.Fog11.Name = "Fog11"
dict.Fog11.Transparency = 0.4833333194255829
dict.Fog11.Color = Color3.new(0.07, 0.07, 0.07)
dict.Fog11.Material = Enum.Material.SmoothPlastic
dict.Fog11.Size = Vector3.new(300.00, 300.00, 300.00)
dict.Fog11.BrickColor = BrickColor.new("Really black")
dict.Fog11.Parent = dict.Fog

dict.Fog7 = Instance.new("MeshPart")
dict.Fog7.Name = "Fog7"
dict.Fog7.Transparency = 0.6499999761581421
dict.Fog7.Color = Color3.new(0.07, 0.07, 0.07)
dict.Fog7.Material = Enum.Material.SmoothPlastic
dict.Fog7.Size = Vector3.new(240.00, 240.00, 240.00)
dict.Fog7.BrickColor = BrickColor.new("Really black")
dict.Fog7.Parent = dict.Fog

dict.Fog16 = Instance.new("MeshPart")
dict.Fog16.Name = "Fog16"
dict.Fog16.Transparency = 0.2750000059604645
dict.Fog16.Color = Color3.new(0.07, 0.07, 0.07)
dict.Fog16.Material = Enum.Material.SmoothPlastic
dict.Fog16.Size = Vector3.new(375.00, 375.00, 375.00)
dict.Fog16.BrickColor = BrickColor.new("Really black")
dict.Fog16.Parent = dict.Fog

dict.Fog6 = Instance.new("MeshPart")
dict.Fog6.Name = "Fog6"
dict.Fog6.Transparency = 0.6916666626930237
dict.Fog6.Color = Color3.new(0.07, 0.07, 0.07)
dict.Fog6.Material = Enum.Material.SmoothPlastic
dict.Fog6.Size = Vector3.new(225.00, 225.00, 225.00)
dict.Fog6.BrickColor = BrickColor.new("Really black")
dict.Fog6.Parent = dict.Fog

dict.Fog10 = Instance.new("MeshPart")
dict.Fog10.Name = "Fog10"
dict.Fog10.Transparency = 0.5249999761581421
dict.Fog10.Color = Color3.new(0.07, 0.07, 0.07)
dict.Fog10.Material = Enum.Material.SmoothPlastic
dict.Fog10.Size = Vector3.new(285.00, 285.00, 285.00)
dict.Fog10.BrickColor = BrickColor.new("Really black")
dict.Fog10.Parent = dict.Fog

dict.Fog8 = Instance.new("MeshPart")
dict.Fog8.Name = "Fog8"
dict.Fog8.Transparency = 0.6083333492279053
dict.Fog8.Color = Color3.new(0.07, 0.07, 0.07)
dict.Fog8.Material = Enum.Material.SmoothPlastic
dict.Fog8.Size = Vector3.new(255.00, 255.00, 255.00)
dict.Fog8.BrickColor = BrickColor.new("Really black")
dict.Fog8.Parent = dict.Fog

dict.Fog14 = Instance.new("MeshPart")
dict.Fog14.Name = "Fog14"
dict.Fog14.Transparency = 0.3583333194255829
dict.Fog14.Color = Color3.new(0.07, 0.07, 0.07)
dict.Fog14.Material = Enum.Material.SmoothPlastic
dict.Fog14.Size = Vector3.new(345.00, 345.00, 345.00)
dict.Fog14.BrickColor = BrickColor.new("Really black")
dict.Fog14.Parent = dict.Fog

dict.Fog23 = Instance.new("MeshPart")
dict.Fog23.Name = "Fog23"
dict.Fog23.Color = Color3.new(0.07, 0.07, 0.07)
dict.Fog23.Material = Enum.Material.SmoothPlastic
dict.Fog23.Size = Vector3.new(480.00, 480.00, 480.00)
dict.Fog23.BrickColor = BrickColor.new("Really black")
dict.Fog23.Parent = dict.Fog

dict.Fog13 = Instance.new("MeshPart")
dict.Fog13.Name = "Fog13"
dict.Fog13.Transparency = 0.4000000059604645
dict.Fog13.Color = Color3.new(0.07, 0.07, 0.07)
dict.Fog13.Material = Enum.Material.SmoothPlastic
dict.Fog13.Size = Vector3.new(330.00, 330.00, 330.00)
dict.Fog13.BrickColor = BrickColor.new("Really black")
dict.Fog13.Parent = dict.Fog

dict.Fog12 = Instance.new("MeshPart")
dict.Fog12.Name = "Fog12"
dict.Fog12.Transparency = 0.4416666626930237
dict.Fog12.Color = Color3.new(0.07, 0.07, 0.07)
dict.Fog12.Material = Enum.Material.SmoothPlastic
dict.Fog12.Size = Vector3.new(315.00, 315.00, 315.00)
dict.Fog12.BrickColor = BrickColor.new("Really black")
dict.Fog12.Parent = dict.Fog

dict.Fog3 = Instance.new("MeshPart")
dict.Fog3.Name = "Fog3"
dict.Fog3.Transparency = 0.8166666626930237
dict.Fog3.Color = Color3.new(0.07, 0.07, 0.07)
dict.Fog3.Material = Enum.Material.SmoothPlastic
dict.Fog3.Size = Vector3.new(180.00, 180.00, 180.00)
dict.Fog3.BrickColor = BrickColor.new("Really black")
dict.Fog3.Parent = dict.Fog

dict.Fog18 = Instance.new("MeshPart")
dict.Fog18.Name = "Fog18"
dict.Fog18.Transparency = 0.19166666269302368
dict.Fog18.Color = Color3.new(0.07, 0.07, 0.07)
dict.Fog18.Material = Enum.Material.SmoothPlastic
dict.Fog18.Size = Vector3.new(405.00, 405.00, 405.00)
dict.Fog18.BrickColor = BrickColor.new("Really black")
dict.Fog18.Parent = dict.Fog

dict.Fog15 = Instance.new("MeshPart")
dict.Fog15.Name = "Fog15"
dict.Fog15.Transparency = 0.3166666626930237
dict.Fog15.Color = Color3.new(0.07, 0.07, 0.07)
dict.Fog15.Material = Enum.Material.SmoothPlastic
dict.Fog15.Size = Vector3.new(360.00, 360.00, 360.00)
dict.Fog15.BrickColor = BrickColor.new("Really black")
dict.Fog15.Parent = dict.Fog

dict.Fog22 = Instance.new("MeshPart")
dict.Fog22.Name = "Fog22"
dict.Fog22.Transparency = 0.02500000037252903
dict.Fog22.Color = Color3.new(0.07, 0.07, 0.07)
dict.Fog22.Material = Enum.Material.SmoothPlastic
dict.Fog22.Size = Vector3.new(465.00, 465.00, 465.00)
dict.Fog22.BrickColor = BrickColor.new("Really black")
dict.Fog22.Parent = dict.Fog

dict.Fog5 = Instance.new("MeshPart")
dict.Fog5.Name = "Fog5"
dict.Fog5.Transparency = 0.7333333492279053
dict.Fog5.Color = Color3.new(0.07, 0.07, 0.07)
dict.Fog5.Material = Enum.Material.SmoothPlastic
dict.Fog5.Size = Vector3.new(210.00, 210.00, 210.00)
dict.Fog5.BrickColor = BrickColor.new("Really black")
dict.Fog5.Parent = dict.Fog

dict.Fog9 = Instance.new("MeshPart")
dict.Fog9.Name = "Fog9"
dict.Fog9.Transparency = 0.5666666626930237
dict.Fog9.Color = Color3.new(0.07, 0.07, 0.07)
dict.Fog9.Material = Enum.Material.SmoothPlastic
dict.Fog9.Size = Vector3.new(270.00, 270.00, 270.00)
dict.Fog9.BrickColor = BrickColor.new("Really black")
dict.Fog9.Parent = dict.Fog

dict.Fog1 = Instance.new("MeshPart")
dict.Fog1.Name = "Fog1"
dict.Fog1.Transparency = 0.8999999761581421
dict.Fog1.Color = Color3.new(0.07, 0.07, 0.07)
dict.Fog1.Material = Enum.Material.SmoothPlastic
dict.Fog1.Size = Vector3.new(150.00, 150.00, 150.00)
dict.Fog1.BrickColor = BrickColor.new("Really black")
dict.Fog1.Parent = dict.Fog

dict.Fog21 = Instance.new("MeshPart")
dict.Fog21.Name = "Fog21"
dict.Fog21.Transparency = 0.06666667014360428
dict.Fog21.Color = Color3.new(0.07, 0.07, 0.07)
dict.Fog21.Material = Enum.Material.SmoothPlastic
dict.Fog21.Size = Vector3.new(450.00, 450.00, 450.00)
dict.Fog21.BrickColor = BrickColor.new("Really black")
dict.Fog21.Parent = dict.Fog

dict.Fog4 = Instance.new("MeshPart")
dict.Fog4.Name = "Fog4"
dict.Fog4.Transparency = 0.7749999761581421
dict.Fog4.Color = Color3.new(0.07, 0.07, 0.07)
dict.Fog4.Material = Enum.Material.SmoothPlastic
dict.Fog4.Size = Vector3.new(195.00, 195.00, 195.00)
dict.Fog4.BrickColor = BrickColor.new("Really black")
dict.Fog4.Parent = dict.Fog

dict.Fog19 = Instance.new("MeshPart")
dict.Fog19.Name = "Fog19"
dict.Fog19.Transparency = 0.15000000596046448
dict.Fog19.Color = Color3.new(0.07, 0.07, 0.07)
dict.Fog19.Material = Enum.Material.SmoothPlastic
dict.Fog19.Size = Vector3.new(420.00, 420.00, 420.00)
dict.Fog19.BrickColor = BrickColor.new("Really black")
dict.Fog19.Parent = dict.Fog

dict.Baseplate = Instance.new("Part")
dict.Baseplate.Name = "Baseplate"
dict.Baseplate.TopSurface = Enum.SurfaceType.Smooth
dict.Baseplate.Color = Color3.new(0.36, 0.36, 0.36)
dict.Baseplate.Anchored = true
dict.Baseplate.Locked = true
dict.Baseplate.Size = Vector3.new(2048.00, 16.00, 2048.00)
dict.Baseplate.BottomSurface = Enum.SurfaceType.Smooth
dict.Baseplate.BrickColor = BrickColor.new("Dark grey metallic")
dict.Baseplate.Position = Vector3.new(0.00, -8.00, 0.00)
dict.Baseplate.CFrame = CFrame.new(0.00, -8.00, 0.00) * CFrame.Angles(-0.00, -0.00, -1.00)
dict.Baseplate.Parent = dict.World

dict.Texture = Instance.new("Texture")
dict.Texture.Face = Enum.NormalId.Top
dict.Texture.StudsPerTileU = 8
dict.Texture.Transparency = 0.800000011920929
dict.Texture.StudsPerTileV = 8
dict.Texture.Color3 = Color3.new(0.00, 0.00, 0.00)
dict.Texture.Texture = "rbxassetid://6372755229"
dict.Texture.Parent = dict.Baseplate

dict.Slider = Instance.new("ImageButton")
dict.Slider.Name = "Slider"
dict.Slider.BorderSizePixel = 0
dict.Slider.BackgroundColor3 = Color3.new(0.00, 0.00, 0.00)
dict.Slider.ImageTransparency = 1
dict.Slider.AnchorPoint = Vector2.new(0.50, 0.50)
dict.Slider.Image = "rbxasset://textures/ui/GuiImagePlaceholder.png"
dict.Slider.Size = UDim2.new(0.00, 50.00, 1.00, 0.00)
dict.Slider.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.Slider.BackgroundTransparency = 1
dict.Slider.Position = UDim2.new(0.00, -1.00, 0.50, 0.00)
dict.Slider.Parent = dict.Viewport

dict.Frame_2 = Instance.new("Frame")
dict.Frame_2.AnchorPoint = Vector2.new(0.50, 0.50)
dict.Frame_2.Size = UDim2.new(0.00, 2.00, 1.00, 0.00)
dict.Frame_2.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.Frame_2.Position = UDim2.new(0.50, 0.00, 0.50, 0.00)
dict.Frame_2.BorderSizePixel = 0
dict.Frame_2.BackgroundColor3 = Color3.new(0.54, 0.54, 0.58)
dict.Frame_2.Parent = dict.Slider

dict.ConnectionOutput = Instance.new("Frame")
dict.ConnectionOutput.Name = "ConnectionOutput"
dict.ConnectionOutput.LayoutOrder = 1
dict.ConnectionOutput.AutomaticSize = Enum.AutomaticSize.X
dict.ConnectionOutput.Size = UDim2.new(0.00, 16.00, 0.00, 16.00)
dict.ConnectionOutput.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.ConnectionOutput.BorderSizePixel = 0
dict.ConnectionOutput.BackgroundTransparency = 1
dict.ConnectionOutput.BackgroundColor3 = Color3.new(1.00, 1.00, 1.00)
dict.ConnectionOutput.Parent = dict.Assets

dict.Type = Instance.new("TextLabel")
dict.Type.Name = "Type"
dict.Type.BorderSizePixel = 0
dict.Type.BackgroundColor3 = Color3.new(1.00, 1.00, 1.00)
dict.Type.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
dict.Type.AnchorPoint = Vector2.new(0.00, 0.50)
dict.Type.TextSize = 14
dict.Type.Size = UDim2.new(0.00, 0.00, 0.00, 16.00)
dict.Type.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.Type.Text = "Bounded Field"
dict.Type.TextColor3 = Color3.new(1.00, 1.00, 1.00)
dict.Type.AutomaticSize = Enum.AutomaticSize.X
dict.Type.BackgroundTransparency = 1
dict.Type.Position = UDim2.new(0.00, 18.00, 0.50, -1.00)
dict.Type.Parent = dict.ConnectionOutput

dict.Image = Instance.new("ImageButton")
dict.Image.Name = "Image"
dict.Image.ImageColor3 = Color3.new(1.00, 0.47, 0.47)
dict.Image.Active = false
dict.Image.BorderSizePixel = 0
dict.Image.BackgroundColor3 = Color3.new(0.55, 0.88, 1.00)
dict.Image.Selectable = false
dict.Image.Image = "rbxassetid://75916662721884"
dict.Image.Size = UDim2.new(0.00, 16.00, 0.00, 16.00)
dict.Image.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.Image.BackgroundTransparency = 1
dict.Image.Parent = dict.ConnectionOutput

dict.Variable = Instance.new("Frame")
dict.Variable.Name = "Variable"
dict.Variable.LayoutOrder = 3
dict.Variable.ClipsDescendants = true
dict.Variable.Size = UDim2.new(1.00, 0.00, 0.00, 48.00)
dict.Variable.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.Variable.Position = UDim2.new(0.00, 0.00, 0.00, 24.00)
dict.Variable.BorderSizePixel = 0
dict.Variable.BackgroundColor3 = Color3.new(0.28, 0.28, 0.28)
dict.Variable.Parent = dict.Assets

dict.TextLabel_13 = Instance.new("TextLabel")
dict.TextLabel_13.BorderSizePixel = 0
dict.TextLabel_13.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
dict.TextLabel_13.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
dict.TextLabel_13.TextSize = 14
dict.TextLabel_13.Size = UDim2.new(1.00, 0.00, 0.00, 24.00)
dict.TextLabel_13.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.TextLabel_13.Text = "Follow Origin"
dict.TextLabel_13.TextColor3 = Color3.new(1.00, 1.00, 1.00)
dict.TextLabel_13.BackgroundTransparency = 1
dict.TextLabel_13.Position = UDim2.new(0.00, 0.00, 0.00, -1.00)
dict.TextLabel_13.Parent = dict.Variable

dict.TextBox = Instance.new("TextBox")
dict.TextBox.BorderSizePixel = 0
dict.TextBox.BackgroundColor3 = Color3.new(0.10, 0.10, 0.10)
dict.TextBox.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
dict.TextBox.TextSize = 14
dict.TextBox.Size = UDim2.new(1.00, -16.00, 0.00, 16.00)
dict.TextBox.TextColor3 = Color3.new(1.00, 1.00, 1.00)
dict.TextBox.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.TextBox.Text = ""
dict.TextBox.BackgroundTransparency = 0.5
dict.TextBox.Position = UDim2.new(0.00, 8.00, 0.00, 26.00)
dict.TextBox.Parent = dict.Variable

dict.UIStroke_13 = Instance.new("UIStroke")
dict.UIStroke_13.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
dict.UIStroke_13.Color = Color3.new(0.54, 0.54, 0.58)
dict.UIStroke_13.Parent = dict.TextBox

dict.UICorner_13 = Instance.new("UICorner")
dict.UICorner_13.CornerRadius = UDim.new(0.00, 4.00)
dict.UICorner_13.Parent = dict.TextBox

dict.NodeMove = Instance.new("Sound")
dict.NodeMove.Name = "NodeMove"
dict.NodeMove.SoundId = "rbxassetid://75290320204186"
dict.NodeMove.Parent = dict.Assets

dict.Input = Instance.new("Frame")
dict.Input.Name = "Input"
dict.Input.LayoutOrder = 1
dict.Input.ClipsDescendants = true
dict.Input.Size = UDim2.new(1.00, 0.00, 0.00, 24.00)
dict.Input.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.Input.Position = UDim2.new(0.00, 0.00, 0.00, 24.00)
dict.Input.BorderSizePixel = 0
dict.Input.BackgroundColor3 = Color3.new(0.22, 0.22, 0.22)
dict.Input.Parent = dict.Assets

dict.TextLabel_14 = Instance.new("TextLabel")
dict.TextLabel_14.BorderSizePixel = 0
dict.TextLabel_14.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
dict.TextLabel_14.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
dict.TextLabel_14.TextSize = 14
dict.TextLabel_14.Size = UDim2.new(1.00, 0.00, 0.00, 24.00)
dict.TextLabel_14.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.TextLabel_14.Text = "Origin"
dict.TextLabel_14.TextColor3 = Color3.new(1.00, 1.00, 1.00)
dict.TextLabel_14.BackgroundTransparency = 1
dict.TextLabel_14.Position = UDim2.new(0.00, 0.00, 0.00, -1.00)
dict.TextLabel_14.Parent = dict.Input

dict.Input_1 = Instance.new("ImageButton")
dict.Input_1.Name = "Input"
dict.Input_1.Active = false
dict.Input_1.BorderSizePixel = 0
dict.Input_1.BackgroundColor3 = Color3.new(1.00, 1.00, 1.00)
dict.Input_1.Selectable = false
dict.Input_1.AnchorPoint = Vector2.new(0.00, 0.50)
dict.Input_1.Image = "rbxassetid://90792136443091"
dict.Input_1.Size = UDim2.new(0.00, 16.00, 0.00, 16.00)
dict.Input_1.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.Input_1.BackgroundTransparency = 1
dict.Input_1.Position = UDim2.new(0.00, 3.00, 0.50, 1.00)
dict.Input_1.Parent = dict.TextLabel_14

dict.TextBox_1 = Instance.new("TextBox")
dict.TextBox_1.BorderSizePixel = 0
dict.TextBox_1.BackgroundColor3 = Color3.new(0.10, 0.10, 0.10)
dict.TextBox_1.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
dict.TextBox_1.TextSize = 14
dict.TextBox_1.Size = UDim2.new(1.00, -16.00, 0.00, 16.00)
dict.TextBox_1.TextColor3 = Color3.new(1.00, 1.00, 1.00)
dict.TextBox_1.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.TextBox_1.Text = ""
dict.TextBox_1.BackgroundTransparency = 0.5
dict.TextBox_1.Position = UDim2.new(0.00, 8.00, 0.00, 26.00)
dict.TextBox_1.Parent = dict.Input

dict.UIStroke_14 = Instance.new("UIStroke")
dict.UIStroke_14.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
dict.UIStroke_14.Color = Color3.new(0.54, 0.54, 0.58)
dict.UIStroke_14.Parent = dict.TextBox_1

dict.UICorner_14 = Instance.new("UICorner")
dict.UICorner_14.CornerRadius = UDim.new(0.00, 4.00)
dict.UICorner_14.Parent = dict.TextBox_1

dict.ComponentExample = Instance.new("Frame")
dict.ComponentExample.Name = "ComponentExample"
dict.ComponentExample.LayoutOrder = 1
dict.ComponentExample.ClipsDescendants = true
dict.ComponentExample.Size = UDim2.new(1.00, 0.00, 0.00, 24.00)
dict.ComponentExample.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.ComponentExample.Position = UDim2.new(0.00, 0.00, 0.00, 24.00)
dict.ComponentExample.BorderSizePixel = 0
dict.ComponentExample.BackgroundColor3 = Color3.new(0.22, 0.22, 0.22)
dict.ComponentExample.Parent = dict.Assets

dict.TextLabel_15 = Instance.new("TextLabel")
dict.TextLabel_15.BorderSizePixel = 0
dict.TextLabel_15.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
dict.TextLabel_15.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
dict.TextLabel_15.TextSize = 14
dict.TextLabel_15.Size = UDim2.new(1.00, 0.00, 0.00, 24.00)
dict.TextLabel_15.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.TextLabel_15.Text = "Origin"
dict.TextLabel_15.TextColor3 = Color3.new(1.00, 1.00, 1.00)
dict.TextLabel_15.BackgroundTransparency = 1
dict.TextLabel_15.Position = UDim2.new(0.00, 0.00, 0.00, -1.00)
dict.TextLabel_15.Parent = dict.ComponentExample

dict.Output_2 = Instance.new("ImageButton")
dict.Output_2.Name = "Output"
dict.Output_2.Active = false
dict.Output_2.BorderSizePixel = 0
dict.Output_2.BackgroundColor3 = Color3.new(0.55, 0.88, 1.00)
dict.Output_2.Selectable = false
dict.Output_2.AnchorPoint = Vector2.new(1.00, 0.50)
dict.Output_2.Size = UDim2.new(0.00, 16.00, 0.00, 16.00)
dict.Output_2.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.Output_2.BackgroundTransparency = 1
dict.Output_2.Position = UDim2.new(1.00, -3.00, 0.50, 1.00)
dict.Output_2.Parent = dict.TextLabel_15

dict.Input_2 = Instance.new("ImageButton")
dict.Input_2.Name = "Input"
dict.Input_2.Active = false
dict.Input_2.BorderSizePixel = 0
dict.Input_2.BackgroundColor3 = Color3.new(1.00, 1.00, 1.00)
dict.Input_2.Selectable = false
dict.Input_2.AnchorPoint = Vector2.new(0.00, 0.50)
dict.Input_2.Image = "rbxassetid://90792136443091"
dict.Input_2.Size = UDim2.new(0.00, 16.00, 0.00, 16.00)
dict.Input_2.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.Input_2.BackgroundTransparency = 1
dict.Input_2.Position = UDim2.new(0.00, 3.00, 0.50, 1.00)
dict.Input_2.Parent = dict.TextLabel_15

dict.TextBox_2 = Instance.new("TextBox")
dict.TextBox_2.BorderSizePixel = 0
dict.TextBox_2.BackgroundColor3 = Color3.new(0.10, 0.10, 0.10)
dict.TextBox_2.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
dict.TextBox_2.TextSize = 14
dict.TextBox_2.Size = UDim2.new(1.00, -16.00, 0.00, 16.00)
dict.TextBox_2.TextColor3 = Color3.new(1.00, 1.00, 1.00)
dict.TextBox_2.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.TextBox_2.Text = ""
dict.TextBox_2.BackgroundTransparency = 0.5
dict.TextBox_2.Position = UDim2.new(0.00, 8.00, 0.00, 26.00)
dict.TextBox_2.Parent = dict.ComponentExample

dict.UICorner_15 = Instance.new("UICorner")
dict.UICorner_15.CornerRadius = UDim.new(0.00, 4.00)
dict.UICorner_15.Parent = dict.TextBox_2

dict.UIStroke_15 = Instance.new("UIStroke")
dict.UIStroke_15.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
dict.UIStroke_15.Color = Color3.new(0.54, 0.54, 0.58)
dict.UIStroke_15.Parent = dict.TextBox_2

dict.ConnectionInput = Instance.new("Frame")
dict.ConnectionInput.Name = "ConnectionInput"
dict.ConnectionInput.LayoutOrder = -1
dict.ConnectionInput.AutomaticSize = Enum.AutomaticSize.X
dict.ConnectionInput.Size = UDim2.new(0.00, 16.00, 0.00, 16.00)
dict.ConnectionInput.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.ConnectionInput.BorderSizePixel = 0
dict.ConnectionInput.BackgroundTransparency = 1
dict.ConnectionInput.BackgroundColor3 = Color3.new(1.00, 1.00, 1.00)
dict.ConnectionInput.Parent = dict.Assets

dict.Type_1 = Instance.new("TextLabel")
dict.Type_1.Name = "Type"
dict.Type_1.BorderSizePixel = 0
dict.Type_1.BackgroundColor3 = Color3.new(1.00, 1.00, 1.00)
dict.Type_1.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
dict.Type_1.AnchorPoint = Vector2.new(0.00, 0.50)
dict.Type_1.TextSize = 14
dict.Type_1.Size = UDim2.new(0.00, 0.00, 0.00, 16.00)
dict.Type_1.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.Type_1.Text = "Entity"
dict.Type_1.TextColor3 = Color3.new(1.00, 1.00, 1.00)
dict.Type_1.AutomaticSize = Enum.AutomaticSize.X
dict.Type_1.BackgroundTransparency = 1
dict.Type_1.Position = UDim2.new(0.00, 18.00, 0.50, -1.00)
dict.Type_1.Parent = dict.ConnectionInput

dict.Image_1 = Instance.new("ImageButton")
dict.Image_1.Name = "Image"
dict.Image_1.ImageColor3 = Color3.new(0.47, 0.71, 1.00)
dict.Image_1.Active = false
dict.Image_1.BorderSizePixel = 0
dict.Image_1.BackgroundColor3 = Color3.new(0.55, 0.88, 1.00)
dict.Image_1.Selectable = false
dict.Image_1.Image = "rbxassetid://75916662721884"
dict.Image_1.Size = UDim2.new(0.00, 16.00, 0.00, 16.00)
dict.Image_1.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.Image_1.BackgroundTransparency = 1
dict.Image_1.Parent = dict.ConnectionInput

dict.Node = Instance.new("CanvasGroup")
dict.Node.Name = "Node"
dict.Node.BorderSizePixel = 0
dict.Node.BackgroundColor3 = Color3.new(0.29, 0.29, 0.36)
dict.Node.AutomaticSize = Enum.AutomaticSize.Y
dict.Node.Size = UDim2.new(0.00, 192.00, 0.00, 0.00)
dict.Node.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.Node.Position = UDim2.new(0.00, 192.00, 0.00, 192.00)
dict.Node.Parent = dict.Assets

dict.Container_2 = Instance.new("ImageButton")
dict.Container_2.Name = "Container"
dict.Container_2.Active = false
dict.Container_2.BorderSizePixel = 0
dict.Container_2.BackgroundColor3 = Color3.new(1.00, 1.00, 1.00)
dict.Container_2.ImageTransparency = 1
dict.Container_2.Selectable = false
dict.Container_2.AutomaticSize = Enum.AutomaticSize.Y
dict.Container_2.Size = UDim2.new(1.00, 0.00, 0.00, 0.00)
dict.Container_2.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.Container_2.BackgroundTransparency = 1
dict.Container_2.Parent = dict.Node

dict.UIListLayout_3 = Instance.new("UIListLayout")
dict.UIListLayout_3.SortOrder = Enum.SortOrder.LayoutOrder
dict.UIListLayout_3.Parent = dict.Container_2

dict.TitleCard_1 = Instance.new("Frame")
dict.TitleCard_1.Name = "TitleCard"
dict.TitleCard_1.Size = UDim2.new(1.00, 0.00, 0.00, 24.00)
dict.TitleCard_1.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.TitleCard_1.BorderSizePixel = 0
dict.TitleCard_1.ZIndex = 2
dict.TitleCard_1.BackgroundColor3 = Color3.new(0.27, 0.43, 0.49)
dict.TitleCard_1.Parent = dict.Container_2

dict.TextLabel_16 = Instance.new("TextLabel")
dict.TextLabel_16.BorderSizePixel = 0
dict.TextLabel_16.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
dict.TextLabel_16.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
dict.TextLabel_16.TextSize = 14
dict.TextLabel_16.Size = UDim2.new(1.00, 0.00, 1.00, 0.00)
dict.TextLabel_16.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.TextLabel_16.Text = "Create Bounded Field"
dict.TextLabel_16.TextColor3 = Color3.new(1.00, 1.00, 1.00)
dict.TextLabel_16.BackgroundTransparency = 1
dict.TextLabel_16.Position = UDim2.new(0.00, 0.00, 0.00, -1.00)
dict.TextLabel_16.Parent = dict.TitleCard_1

dict.Frame_3 = Instance.new("Frame")
dict.Frame_3.AnchorPoint = Vector2.new(0.00, 0.50)
dict.Frame_3.Size = UDim2.new(1.00, 0.00, 0.00, 2.00)
dict.Frame_3.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.Frame_3.Position = UDim2.new(0.00, 0.00, 1.00, -1.00)
dict.Frame_3.BorderSizePixel = 0
dict.Frame_3.BackgroundColor3 = Color3.new(0.54, 0.54, 0.58)
dict.Frame_3.Parent = dict.TitleCard_1

dict.UICorner_16 = Instance.new("UICorner")
dict.UICorner_16.CornerRadius = UDim.new(0.00, 4.00)
dict.UICorner_16.Parent = dict.Node

dict.UIStroke_16 = Instance.new("UIStroke")
dict.UIStroke_16.Color = Color3.new(0.54, 0.54, 0.58)
dict.UIStroke_16.Thickness = 2
dict.UIStroke_16.Parent = dict.Node

dict.NodeListContainer_1 = Instance.new("Frame")
dict.NodeListContainer_1.Name = "NodeListContainer"
dict.NodeListContainer_1.AutomaticSize = Enum.AutomaticSize.Y
dict.NodeListContainer_1.Size = UDim2.new(1.00, 0.00, 0.00, 48.00)
dict.NodeListContainer_1.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.NodeListContainer_1.BorderSizePixel = 0
dict.NodeListContainer_1.BackgroundTransparency = 0.5
dict.NodeListContainer_1.BackgroundColor3 = Color3.new(0.00, 0.00, 0.00)
dict.NodeListContainer_1.Parent = dict.Assets

dict.NodeData_1 = Instance.new("TextLabel")
dict.NodeData_1.Name = "NodeData"
dict.NodeData_1.TextWrapped = true
dict.NodeData_1.BorderSizePixel = 0
dict.NodeData_1.TextYAlignment = Enum.TextYAlignment.Top
dict.NodeData_1.BackgroundColor3 = Color3.new(0.41, 0.16, 0.16)
dict.NodeData_1.FontFace = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Regular, Enum.FontStyle.Normal)
dict.NodeData_1.TextXAlignment = Enum.TextXAlignment.Left
dict.NodeData_1.TextSize = 14
dict.NodeData_1.Size = UDim2.new(1.00, -12.00, 0.00, 28.00)
dict.NodeData_1.BorderColor3 = Color3.new(0.00, 0.00, 0.00)
dict.NodeData_1.Text = "This is the constructor node for Bounded Fields. It takes an Entity as its origin and an optional Size vector, and is used to define areas for targeting, detection, and spatial effects. TestTestTestTestTestTestTestTestTestTestTestTestTestTest"
dict.NodeData_1.TextColor3 = Color3.new(1.00, 1.00, 1.00)
dict.NodeData_1.AutomaticSize = Enum.AutomaticSize.Y
dict.NodeData_1.BackgroundTransparency = 1
dict.NodeData_1.Position = UDim2.new(0.00, 6.00, 0.00, 20.00)
dict.NodeData_1.Parent = dict.NodeListContainer_1

table.clear(dict)
task.defer(script.Destroy, script)

return nil
--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local system = ReplicatedStorage.SpellSystem

local types = require(system.Types)

local Images = {
	Square = {
		Default = "rbxassetid://75916662721884",
		Set = "rbxassetid://134824925500889"
	},
	UpArrow = {
		Default = "rbxassetid://114571941734854",
		Set = "rbxassetid://77104706560659"
	},
	LeftArrow = {
		Default = "rbxassetid://90626800430147",
		Set = "rbxassetid://92357106502356"
	},
	RightArrow = {
		Default = "rbxassetid://90792136443091",
		Set = "rbxassetid://81582156418262"
	},
}

local portTypes: {[string]: types.PortType} = {
	Number = {
		TypeName = "number",
		InheritsFrom = {"Comparable", "Data"},
		Color = Color3.fromRGB(80, 160, 255),
		Image = {
			Set = Images.UpArrow.Set,
			Single = Images.UpArrow.Default,
		},
	},

	Vector3 = {
		TypeName = "Vector3",
		InheritsFrom = {"Comparable", "Data"},
		Color = Color3.fromRGB(100, 180, 255),
		Image = {
			Set = Images.UpArrow.Set,
			Single = Images.UpArrow.Default,
		},
	},

	Entity = {
		TypeName = "Entity",
		InheritsFrom = {},
		Color = Color3.fromRGB(120, 200, 120),
		Image = {
			Set = Images.Square.Set,
			Single = Images.Square.Default,
		},
	},

	BoundedEntity = {
		TypeName = "BoundedEntity",
		InheritsFrom = {"Entity"},
		Color = Color3.fromRGB(100, 220, 140),
		Image = {
			Set = Images.Square.Set,
			Single = Images.Square.Default,
		},
	},

	Comparable = {
		TypeName = "Comparable",
		InheritsFrom = {},
		Color = Color3.fromRGB(200, 200, 100),
		Image = {
			Set = Images.LeftArrow.Set,
			Single = Images.LeftArrow.Default,
		},
	},

	Data = {
		TypeName = "Data",
		InheritsFrom = {},
		Color = Color3.fromRGB(150, 150, 255),
		Image = {
			Set = Images.LeftArrow.Set,
			Single = Images.LeftArrow.Default,
		},
	},
	
	Generic = {
		TypeName = "Generic",
		InheritsFrom = {},
		Color = Color3.fromRGB(200, 200, 200),
		Image = {
			Set = Images.UpArrow.Set,
			Single = Images.UpArrow.Default,
		},
	},

	ControlFlow = {
		TypeName = "ControlFlow",
		InheritsFrom = {},
		Color = Color3.fromRGB(255, 170, 0),
		Image = {
			Set = Images.LeftArrow.Set,
			Single = Images.LeftArrow.Default,
		},
	},

	Boolean = {
		TypeName = "Boolean",
		InheritsFrom = {},
		Color = Color3.fromRGB(255, 120, 80),
		Image = {
			Set = Images.Square.Set,
			Single = Images.Square.Default,
		},
	},

	String = {
		TypeName = "String",
		InheritsFrom = {"Data"},
		Color = Color3.fromRGB(200, 160, 80),
		Image = {
			Set = Images.Square.Set,
			Single = Images.Square.Default,
		},
	},

	-- Spatial region type produced by Create Bounded Field and consumed by field query nodes.
	BoundedField = {
		TypeName = "BoundedField",
		InheritsFrom = {},
		Color = Color3.fromRGB(67, 110, 125),
		Image = {
			Set = Images.Square.Set,
			Single = Images.Square.Default,
		},
	},

	-- Moving projectile entity type produced by Create Mana Bolt and similar nodes.
	Projectile = {
		TypeName = "Projectile",
		InheritsFrom = {},
		Color = Color3.fromRGB(125, 72, 79),
		Image = {
			Set = Images.RightArrow.Set,
			Single = Images.RightArrow.Default,
		},
	},
}

return portTypes
--!strict
local replicatedStorage = game:GetService("ReplicatedStorage")

local system = replicatedStorage.SpellSystem
local sharedSystem = system.Shared

local types = require(system.Types)
local validator = require(sharedSystem.Execution.Validator)

local node = {
	NodeId = "Example Node",
	ImpactsScene = true,
	NodeColor = Color3.new(0.145098, 0.27451, 0.372549),
	
	ShortDescription = "This is a description of an example node.",
	Description = "This is a long description of an example node.",
	NodeGroup = "Example",
	
	ManaCost = 15,
	Complexity = 5,
} :: types.NodeDataWithFunction

node.Components = {
	{
		Position = 1,
		ComponentName = "Example Input",

		Required = true,
		Behavior = "Input",
		TypeData = {
			Kind = "Generic",
			Set = false,
			GenericName = "T",
			RequiresType = "Data"
		}
	},
	
	{
		Position = 2,
		ComponentName = "Example Variable",

		Required = false,
		DefaultValue = "10",
		Behavior = "Variable",
		TypeData = {
			Kind = "Concrete",
			Set = false,
			Type = "Number"
		}
	},
	
	{
		Position = 3,
		ComponentName = "Example Output",

		Required = true,
		Behavior = "Output",
		TypeData = {
			Kind = "Generic",
			Set = false,
			GenericName = "T",
			RequiresType = "never"
		}
	}
}

node.Run = function(context: types.Context, inputs: {[string]: types.DataPacket<any>}): ({[string]: types.DataPacket<any>}, number?)
	
	return {}, nil
end

return node

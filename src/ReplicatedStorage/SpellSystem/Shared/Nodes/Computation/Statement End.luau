--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local system = ReplicatedStorage.SpellSystem
local types = require(system.Types)
local NT = require(system.Shared.NodeTypes)

local node = {} :: types.NodeDataWithFunction

node.NodeId           = "Statement End"
node.NodeColor        = Color3.new(0.294, 0.196, 0.392)
node.ImpactScene      = false
node.ShortDescription = "Marks the end of a loop or if-statement body."
node.Description      = "Acts as a visual terminator for a subspell body. Functionally a no-op — execution of the subspell simply stops here and control returns to the parent context (For Loop / For Each). Using this outside a subspell body has no effect."
node.NodeGroup        = "Computation"
node.ManaCost         = 0
node.Complexity       = 1

node.Components = {
	{ Position = 1, ComponentName = "Any", Required = false, Behavior = "Input", TypeData = NT.GENERIC },
}

node.Run = function(context: types.Context, inputs: {[string]: types.DataPacket<any>}): ({[string]: types.DataPacket<any>}, number?)
	context:Stop()
	return {}
end

return node

--!strict
local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local MAX_EVALUATIONS = 512

local system = ReplicatedStorage.SpellSystem
local types = require(system.Types)

local nodeRegister = require(system.Shared.Execution.NodeRegister)
local nodeFunctions = nodeRegister.funcs

local validator = require(system.Shared.Execution.Validator)

local mt = {}
mt.__index = mt

local function NodeDelay(self: types.Context)
	task.wait(self.Caster.CastingSpeed or .1)
end

local function IsSetType(typeData: types.TypeData): boolean
	if typeData.Kind == "ControlFlow" then return false end
	return typeData.Set
end

local function UnwrapSetType(typeData: types.TypeData): types.TypeData
	if typeData.Kind == "Concrete" then
		return {Kind = "Concrete", Set = false, Type = typeData.Type}
	elseif typeData.Kind == "Generic" then
		return {Kind = "Generic", Set = false, GenericName = typeData.GenericName, RequiresType = typeData.RequiresType}
	end
	return typeData
end

local function WrapAsSetType(typeData: types.TypeData): types.TypeData
	if typeData.Kind == "Concrete" then
		return {Kind = "Concrete", Set = true, Type = typeData.Type}
	elseif typeData.Kind == "Generic" then
		return {Kind = "Generic", Set = true, GenericName = typeData.GenericName, RequiresType = typeData.RequiresType}
	end
	return typeData
end

function mt.EvaluateDataPacket<T>(self: types.Context, packet: types.DataPacket<T>, requiredType: string): T?
	assert(validator.IsValueOfType(packet.Type, requiredType), "Error in packet typing.")
	
	return packet.Value
end

function mt.JumpTo(self: types.Context, to: number)
	if self.State ~= "Running" or self.TotalEvaluations >= MAX_EVALUATIONS then
		return
	end
	
	self.CurrentStep = to
	
	local value = self:ExecuteCurrentNode()
	
	if value then
		self:JumpTo(value)
	else
		self:Next()
	end
end

function mt.Next(self: types.Context)
	self:JumpTo(self.CurrentStep + 1)
end

function mt.ExecuteCurrentNode(self: types.Context): number?
	self.TotalEvaluations += 1

	local nodeKey = self.Spell[self.CurrentStep]
	if not nodeKey then self:Stop() return nil end

	local node = self.Nodes[nodeKey]
	assert(node, `NodeKey: {nodeKey} exists, but node does not.`)

	local vars: {[string]: types.DataPacket<any>} = {}

	for i, requirement in node.Requires do
		if requirement.Filled then
			vars[requirement.InputName] = self.Outputs[requirement.From][requirement.OutputName]
		elseif requirement.FallbackValue then
			vars[requirement.InputName] = requirement.FallbackValue :: types.DataPacket<any>
		end
	end

	for i, var in node.Variables do
		vars[var.Name] = var.Value
	end

	-- Determine if any input is a Set; if so, fan-out one call per element
	local setSize = 0
	for _, packet in vars do
		if IsSetType(packet.Type) then
			local arr = packet.Value :: {any}
			if #arr > setSize then
				setSize = #arr
			end
		end
	end

	local result: {[string]: types.DataPacket<any>}
	local goto: number?

	if setSize > 0 then
		local collectedResults: {{[string]: types.DataPacket<any>}} = table.create(setSize)
		local collectedGotos: {number?} = table.create(setSize)
		local pending = setSize
		local resumeTarget = coroutine.running()

		for i = 1, setSize do
			local iterVars: {[string]: types.DataPacket<any>} = {}
			for name, packet in vars do
				if IsSetType(packet.Type) then
					local arr = packet.Value :: {any}
					iterVars[name] = {Type = UnwrapSetType(packet.Type), Value = arr[i]}
				else
					iterVars[name] = packet
				end
			end

			task.spawn(function()
				local iterResult, iterGoto = nodeFunctions[node.Id](self, iterVars)
				collectedResults[i] = iterResult
				collectedGotos[i] = iterGoto
				pending -= 1
				if pending == 0 then
					task.spawn(resumeTarget)
				end
			end)
		end

		if pending > 0 then
			coroutine.yield()
		end

		result = {}
		for _, iterResult in collectedResults do
			for key, packet in iterResult do
				if not result[key] then
					result[key] = {Type = WrapAsSetType(packet.Type), Value = {}}
				end
				table.insert(result[key].Value :: {any}, packet.Value)
			end
		end

		for _, g in collectedGotos do
			if g then
				goto = g
				break
			end
		end
	else
		result, goto = nodeFunctions[node.Id](self, vars)
	end

	self.Outputs[nodeKey] = result

	NodeDelay(self)

	return goto
end

function mt.SpawnSubSpell(self: types.Context, id: number)
	self.State = "Subspell"
	local subContext = mt.new(self.EntityManager, self.Caster, {Nodes = self.Nodes, Spell = self.SubSpells[id], SubSpells = {}}, self.World)
	
	subContext.Outputs = table.clone(self.Outputs)
	
	local originalLenth = #self.OwnedEntities
	
	subContext.State = "Running"
	
	subContext:Next()
	subContext:CleanUp()

	self.State = "Running"	
end

function mt.Run(self: types.Context)
	self.State = "Running"
	
	self:Next()
end

function mt.Stop(self: types.Context)
	self.State = "Halted"
end

function mt.RegisterEntity(self: types.Context, entity: types.Entity<types.AnyExtension>)
	table.insert(self.OwnedEntities, entity)
	self.EntityManager:Register(entity)
end

function mt.CleanUp(self: types.Context)
	for i, entity in self.OwnedEntities do
		self.EntityManager:Unregister(entity)
	end
end

function mt.new(entityManager: types.EntityManager, caster: types.Entity<types.CasterExtension>, compiledSpell: types.CompiledSpell, world: WorldRoot?): types.Context
	local self = setmetatable({
		World = world or workspace,
		EntityManager = entityManager,
		RunContext = RunService:IsClient() and "Client" or "Server",
		
		Nodes = compiledSpell.Nodes,
		Spell = compiledSpell.Spell,
		SubSpells = compiledSpell.SubSpells,
		
		Outputs = {},
		
		Caster = caster,
		OwnedEntities = {},
		
		TotalEvaluations = 0,
		CurrentStep = 0,
		State = "Starting",
		
		SpellId = HttpService:GenerateGUID(),
		StartTime = os.clock()
	} :: any, mt) :: types.Context

	return self	
end

return mt
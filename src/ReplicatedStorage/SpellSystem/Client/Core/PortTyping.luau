--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local system = ReplicatedStorage.SpellSystem

local types = require(system.Types)
local portTypes = require(system.Client.Data.PortTypes)

local portTyping = {}

function portTyping.SetType(port: ImageButton, typeData: types.TypeData): string
	local typeReference: types.PortType
	local name: string
	local set = false
	
	if typeData.Kind == "ControlFlow" then
		typeReference = portTypes["ControlFlow"]
		name = "Control Flow"
	elseif typeData.Kind == "Concrete" then
		typeReference = portTypes[typeData.Type]
		assert(typeReference, `PortType for type {(typeData :: any).Type}`)
		set = typeData.Set
		name = typeData.Type
	else
		typeReference = portTypes["Generic"]
		set = typeData.Set
		name = typeData.GenericName
	end
	
	if set then
		port.Image = typeReference.Image.Set
	else
		port.Image = typeReference.Image.Single
	end
	
	port.ImageColor3 = typeReference.Color
	
	return name
end

function portTyping.GetTypeString(typeData: types.TypeData): string
	local typeReference: types.PortType
	local name: string
	local set = false

	if typeData.Kind == "ControlFlow" then
		return "Control Flow"
	elseif typeData.Kind == "Concrete" then
		return typeData.Type
	else
		return typeData.GenericName
	end
end

function portTyping.DoTypesMatch(outputType: types.TypeData, inputType: types.TypeData)
	if outputType.Kind ~= "Concrete" or inputType.Kind ~= "Concrete" then
		if outputType.Kind == "Generic" then
			return portTyping.DoesNewTypeFitGeneric(outputType, inputType)
		end
		
		if inputType.Kind == "Generic" then
			return portTyping.DoesNewTypeFitGeneric(inputType, outputType)
		end
		
		return outputType.Kind == "ControlFlow" and inputType.Kind == "ControlFlow"
	end
	
	return outputType.Type == inputType.Type and outputType.Set == inputType.Set
end

function portTyping.DoesNewTypeFitGeneric(genericData: types.TypeData, newType: types.TypeData): boolean
	if newType.Kind ~= "Concrete" or genericData.Kind ~= "Generic" then
		return false
	end
	
	local portType = portTypes[newType.Type]
	if not genericData.RequiresType or newType.Type == genericData.RequiresType or table.find(portType.InheritsFrom, genericData.RequiresType) then
		return true
	end

	return false
end

function portTyping.UpdateGeneric(port: ImageButton, newType: types.TypeData)
	portTyping.SetType(port, newType)
end

return portTyping
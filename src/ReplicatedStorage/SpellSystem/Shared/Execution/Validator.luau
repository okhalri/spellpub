--!strict
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local system = ReplicatedStorage.SpellSystem
local types = require(system.Types)

local function parseNumber(str: string): number?
	return tonumber(str)
end

local function parseNumbersFromString(str: string): {number}?
	local nums = {}
	
	for n in string.gmatch(str, "[0-9.-]+") do
		local num = tonumber(n)
		if not num then return nil end
		table.insert(nums, num)
	end
	
	return nums
end


local validationFunctions: {[string]: (string) -> any?} = {
	["Vector3"] = function(input: string): Vector3?
		local nums = parseNumbersFromString(input)
		if not nums or #nums ~= 3 then return nil end
		return Vector3.new(nums[1], nums[2], nums[3])
	end,

	["Number"] = function(input: string): number?
		return parseNumber(input)
	end,

	["Boolean"] = function(input: string): boolean?
		local value = string.lower(input)
		if value == "true" or value == "1" or value == "yes" then
			return true
		elseif value == "false" or value == "0" or value == "no" then
			return false
		end
		return nil
	end,

	["String"] = function(input: string): string
		return input
	end,

	["Color3"] = function(input: string): Color3?
		local nums = parseNumbersFromString(input)
		if not nums or #nums ~= 3 then return nil end

		if nums[1] > 1 or nums[2] > 1 or nums[3] > 1 then
			return Color3.fromRGB(nums[1], nums[2], nums[3])
		end

		return Color3.new(nums[1], nums[2], nums[3])
	end,

	["Vector2"] = function(input: string): Vector2?
		local nums = parseNumbersFromString(input)
		if not nums or #nums ~= 2 then return nil end
		return Vector2.new(nums[1], nums[2])
	end,

	["CFrame"] = function(input: string): CFrame?
		local nums = parseNumbersFromString(input)
		if not nums then return nil end

		if #nums == 3 then
			return CFrame.new(nums[1], nums[2], nums[3])
		elseif #nums == 12 then
			return CFrame.new(table.unpack(nums) :: any) 
		end

		return nil
	end,
}


local validator = {}

function validator.Validate(typeData: types.TypeData, value: string): any?
	if not value then
		return nil
	end

	local toValidateAgainst = typeData.Kind == "Concrete" and typeData.Type

	if not toValidateAgainst then
		return nil
	end

	if validationFunctions[toValidateAgainst] then
		return validationFunctions[toValidateAgainst](value)
	end
	
	return nil
end


function validator.IsValueOfType(typeData: types.TypeData, value: string?): boolean
	if not value then
		return false
	end
	
	local toValidateAgainst = typeData.Kind == "Concrete" and typeData.Type

	if not toValidateAgainst then
		return false
	end
	
	if validationFunctions[toValidateAgainst] and validationFunctions[toValidateAgainst](value) ~= nil then
		return true
	end
	
	return false
end

return validator

function string.AsBytes(str)
	local res = {}
	for _, cp in utf8.codes(str) do
		table.insert(res, utf8.char(cp))
	end

	return res
end

function string.SafeArg(str)
	local argTable = {}
	local currentArg = ""
	local inQuote = false
	local lastWasSpace = false

	for _, char in ipairs(string.AsBytes(str)) do
		if char == '"' or char == "'" then
			inQuote = not inQuote
			lastWasSpace = false
		elseif char == " " and not inQuote then
			if not lastWasSpace then
				table.insert(argTable, currentArg)
				currentArg = ""
			end
			lastWasSpace = true
		else
			currentArg = currentArg .. char
			lastWasSpace = false
		end
	end

	table.insert(argTable, currentArg)
	return argTable
end

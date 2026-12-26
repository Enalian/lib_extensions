function string.AsBytes(str)
	local res = {}
	if isfunction(utf8.sub) then
		for i = 1, utf8.len(str) do
			table.insert(res, utf8.sub(str, i, i))
		end
	else
		for ch in string.gmatch(str, "[%z\1-\127\194-\244][\128-\191]*") do
			table.insert(res, ch)
		end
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

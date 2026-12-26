function string.AsBytes(str)
	local res = {}
	for ch in string.gmatch(str, "[%z\1-\127\194-\244][\128-\191]*") do
		table.insert(res, ch)
	end

	return res
end

function utf8.AsBytes(str)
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

function string.EscapeArg(str)
	if str:find(" ", 1, true) or str:find("\t", 1, true) or str:find("\n", 1, true) then
		str = string.Replace(str, "\t", "    ")
		str = string.Replace(str, "\n", "\t")
		return string.format("%q", str)
	end
end

function string.TrimPrefixChar(str, char)
	if not isstring(char) or char == "" or #char > 1 then
		return str
	end

	local step = #char
	while #str >= step and string.sub(str, 1, step) == char do
		str = string.sub(str, step + 1)
	end

	return str
end

function string.TrimSuffixChar(str, char)
	if not isstring(char) or char == "" or #char > 1 then
		return str
	end

	local step = #char
	while #str >= step and string.sub(str, #str - step + 1, #str) == char do
		str = string.sub(str, 1, #str - step)
	end

	return str
end

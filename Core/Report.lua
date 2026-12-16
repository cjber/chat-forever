---@type string, CFNamespace
local _, ns = ...

if ns.broken then
	return
end

-- Natter Forever's own lines in /natterforever report: settings that differ from today's defaults, and which
-- switched-on features are standing down for another addon. Feature keys rather than their names, so the report
-- reads the same in every locale.

---@param value any
---@return string
local function Show(value)
	if value == true then
		return "on"
	elseif value == false then
		return "off"
	end
	return tostring(value)
end

-- The report's Natter Forever lines.
---@return string[]
function ns.ReportLines()
	local changed, conflicts = {}, {}
	for _, feature in ipairs(ns.features) do
		local key = feature.key
		local value = ns.db and ns.db[key]
		if value ~= nil and value ~= feature.default then
			changed[#changed + 1] = ("%s=%s"):format(key, Show(value))
		end
		local on = value ~= nil and value ~= false
		local conflict = on and ns.ConflictOf(key)
		if conflict then
			conflicts[#conflicts + 1] = ("%s (%s)"):format(key, conflict)
		end
	end
	local function Line(label, list)
		return ("%s: %s"):format(label, list[1] and table.concat(list, ", ") or "none")
	end
	return {
		Line("Differs from default", changed),
		Line("Standing down for", conflicts),
	}
end

---@type string, CFNamespace
local _, ns = ...

if ns.broken then
	return
end

-- The feature keys whose values this addon took from Tweaks Forever while the chat options lived there, and the two
-- saved CVar values that belong to two of them. Copied once, matched by key, so a player who had an option on keeps
-- it. A key Tweaks never saved is left out and this addon's default applies.
local KEYS = {
	"chatShortNames",
	"chatClassLevels",
	"chatTimestamps",
	"chatFoldRepeats",
	"chatItemIcons",
	"chatMentions",
	"chatWebLinks",
	"chatHistory",
	"chatWhisperTabs",
	"chatWhisperUnread",
	"chatLastGrouped",
	"chatPlayerCard",
	"chatBagLinks",
}

-- The account saved values the class colour and whisper tab options keep beside their feature key.
local SAVED = { "chatClassColorSaved", "chatWhisperModeSaved" }

-- True once this addon has looked for Tweaks Forever's saved settings. Kept in ChatForeverDB.
local FLAG = "importedFromTweaks"

-- Copy the player's current chat settings from Tweaks Forever the first time this addon loads, then remember that the
-- copy happened so a later change there never overwrites a choice made here. A session without Tweaks Forever is a
-- no-op: there is nothing to carry and the flag still goes in, so installing Tweaks later does not import its
-- defaults over this addon's settings.
---@param db CFDatabase this addon's account saved variables
---@param source table<string, any>? the other addon's saved variables
function ns.ImportTweaks(db, source)
	if type(db) ~= "table" or db[FLAG] then
		return false
	end
	if type(source) == "table" then
		for _, key in ipairs(KEYS) do
			if source[key] ~= nil then
				db[key] = source[key]
			end
		end
		for _, key in ipairs(SAVED) do
			if source[key] ~= nil then
				db[key] = source[key]
			end
		end
	end
	db[FLAG] = true
	return true
end

-- Copy this character's player records (the "Grouped with you" line and the player card read them) from Tweaks
-- Forever once, the same way: a character that already has its own records, or has looked before, keeps them.
---@param char table this addon's per-character saved variables
---@param source table<string, any>? the other addon's per-character saved variables
function ns.ImportTweaksPlayers(char, source)
	if type(char) ~= "table" or char[FLAG] then
		return
	end
	if char.chatPlayers == nil and type(source) == "table" and type(source.chatPlayers) == "table" then
		char.chatPlayers = source.chatPlayers
	end
	char[FLAG] = true
end

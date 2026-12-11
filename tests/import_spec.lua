-- Settings import (Core/Import.lua, Core/Core.lua): the chat options this addon took from Tweaks Forever are copied
-- once on the first login, an absent Tweaks Forever is a no-op, and a later change there never overwrites a choice
-- made here. The defaults still fill every key the copy did not provide.

local function Load(env, ns)
	setfenv(assert(loadfile("Core/Import.lua")), env)("ChatForever", ns)
end

-- The module on its own: a source table copies its named keys and saves values, a missing one copies nothing, and the
-- flag stops a second read.
do
	local env = setmetatable({
		TweaksForeverDB = {
			chatShortNames = true,
			chatItemIcons = false,
			chatWhisperTabs = true,
			chatClassColorSaved = "1",
			chatWhisperModeSaved = "",
			unrelated = true,
		},
	}, { __index = _G })
	local ns = {}
	Load(env, ns)
	local db = {}
	assert(ns.ImportTweaks(db, env.TweaksForeverDB), "the first import runs")
	assert(db.chatShortNames == true and db.chatItemIcons == false, "both on and off values are copied")
	assert(db.chatWhisperTabs == true, "a switched-on option is copied")
	assert(db.chatClassColorSaved == "1" and db.chatWhisperModeSaved == "", "the saved CVar values come too")
	assert(db.unrelated == nil, "a key that did not move is not copied")
	assert(db.importedFromTweaks == true, "the import is remembered")

	env.TweaksForeverDB.chatShortNames = false
	env.TweaksForeverDB.chatWebLinks = true
	assert(not ns.ImportTweaks(db, env.TweaksForeverDB), "a later load imports nothing")
	assert(db.chatShortNames == true and db.chatWebLinks == nil, "a later change in Tweaks is not copied")

	local fresh = {}
	assert(ns.ImportTweaks(fresh, nil), "an absent Tweaks Forever still marks the first load")
	assert(next(fresh) ~= nil and fresh.importedFromTweaks == true, "and copies no setting")

	-- This character's player records come once; a later Tweaks record is not read again.
	local tweaksChar = { chatPlayers = { thrall = { grouped = 1 } } }
	local char = {}
	ns.ImportTweaksPlayers(char, tweaksChar)
	assert(char.chatPlayers.thrall.grouped == 1, "the player records are copied")
	assert(char.importedFromTweaks == true, "the character copy is remembered")
	tweaksChar.chatPlayers = { jaina = { grouped = 2 } }
	ns.ImportTweaksPlayers(char, tweaksChar)
	assert(char.chatPlayers.jaina == nil, "a later Tweaks record is not copied")
	local own = { chatPlayers = { varian = { grouped = 3 } } }
	ns.ImportTweaksPlayers(own, { chatPlayers = { thrall = {} } })
	assert(own.chatPlayers.thrall == nil and own.chatPlayers.varian, "a character's own records are kept")
end

-- Through Core/Core.lua's login: the saved variables are read before the feature defaults are filled.
do
	local events = {}
	local attached
	local env = setmetatable({
		ChatForeverDB = nil,
		TweaksForeverDB = { chatShortNames = true, chatItemIcons = false, chatClassColorSaved = "1" },
		ChatForeverCharDB = nil,
		C_AddOns = {
			IsAddOnLoaded = function()
				return false
			end,
			GetAddOnMetadata = function()
				return nil
			end,
		},
		CreateFrame = function()
			local frame = {}
			function frame.RegisterEvent()
				return true
			end
			function frame.SetScript(_, script, fn)
				if script == "OnEvent" then
					events[#events + 1] = fn
				end
			end
			return frame
		end,
		Settings = {
			SetOnValueChangedCallback = function() end,
		},
		ForeverCore = {
			Register = function()
				return {
					SafeCall = function(_, fn, ...)
						return pcall(fn, ...)
					end,
					Attach = function(db)
						attached = db
					end,
				}
			end,
		},
	}, { __index = _G })
	env._G = env
	local ns = {
		L = setmetatable({}, {
			__index = function(_, key)
				return key
			end,
		}),
	}
	-- A login as the client runs it: every addon file loads, registers its features, then PLAYER_LOGIN fires.
	local function Login()
		Load(env, ns)
		setfenv(assert(loadfile("Core/Core.lua")), env)("ChatForever", ns)
		ns.Feature({
			key = "chatShortNames",
			category = "Chat",
			section = "Names and links",
			name = "Short channel names",
			default = false,
		})
		ns.Feature({
			key = "chatItemIcons",
			category = "Chat",
			section = "Names and links",
			name = "Item icons in chat",
			default = false,
		})
		ns.Feature({
			key = "chatWebLinks",
			category = "Chat",
			section = "Names and links",
			name = "Clickable web links",
			default = false,
		})
		events[#events]({}, "PLAYER_LOGIN")
	end
	Login()

	assert(env.ChatForeverDB.chatShortNames == true, "login copies a switched-on option")
	assert(env.ChatForeverDB.chatItemIcons == false, "and keeps a switched-off one off")
	assert(env.ChatForeverDB.chatWebLinks == false, "a setting Tweaks never saved takes this addon's default")
	assert(env.ChatForeverDB.chatClassColorSaved == "1", "the saved class colour value comes with it")
	assert(env.ChatForeverDB.importedFromTweaks == true, "login remembers the import")
	assert(attached == env.ChatForeverDB, "the shared services read the same table")
	assert(type(env.ChatForeverCharDB) == "table", "the per-character table exists even when empty")

	-- A /reload keeps the saved values, and a change made in Tweaks after the copy is not read again.
	env.TweaksForeverDB.chatShortNames = false
	env.TweaksForeverDB.chatWebLinks = true
	Login()
	assert(env.ChatForeverDB.chatShortNames == true, "a later Tweaks change does not overwrite this addon")
	assert(env.ChatForeverDB.chatWebLinks == false, "and a newly saved Tweaks key is not copied")

	-- A fresh install without Tweaks Forever: nothing to copy, the defaults fill in, and the first load is recorded.
	env.ChatForeverDB = nil
	env.TweaksForeverDB = nil
	Login()
	assert(env.ChatForeverDB.importedFromTweaks == true, "an absent Tweaks Forever is a no-op with the flag set")
	assert(env.ChatForeverDB.chatShortNames == false, "every option starts off")
end

print("import: ok")

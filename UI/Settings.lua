---@type string, CFNamespace
local _, ns = ...

if ns.broken then
	return
end
local L = ns.L

-- Options → AddOns → Natter Forever: one stock page, under the same headings Tweaks Forever's Chat page used. A
-- feature another addon already handles is greyed out, its tooltip naming that addon.
-- Every row goes in through Settings.RegisterInitializer, which inserts it from Blizzard's secure delegate.
-- Settings.CreateCheckbox and layout:AddInitializer insert from our code instead, and the settings search reads every
-- layout, so that tainted it: a restricted button in the results was then blocked and blamed on us.
-- Feature files declare their name, tooltip and option labels in English; they are translated here, where they are
-- shown (tools/phrases.py lists them for translators).

-- Blizzard's row data, built in secure execution. CreateSecureDelegate wraps a client function so a call from our
-- code runs as the client, not as the addon: without it, what we hand Blizzard to read in its secure row build
-- carries our taint, and the gamepad navigation fields the build then writes taint the binding stack when the panel
-- closes. The delegate is absent on some Forever builds; there the direct call is all there is.
local delegates = setmetatable({}, { __mode = "k" })
---@param fn function
---@return function
local function Secure(fn)
	if type(CreateSecureDelegate) ~= "function" then
		return fn
	end
	local delegate = delegates[fn]
	if not delegate then
		delegate = CreateSecureDelegate(fn)
		delegates[fn] = delegate
	end
	return delegate
end

-- A row that can never carry a note gets its text, not a function. Under the gamepad interface the cursor shows a
-- row's tooltip and then, in the same call, a dropdown or slider row pushes its footer bindings, so a tooltip function
-- of ours there taints the binding stack the gamepad action bar reads before a protected call. With the gamepad
-- interface on every row gets its text, read here as it registers; otherwise only a feature with a conflict keeps a
-- function, read as it shows.
---@param feature CFFeature
---@return string|fun(): string?|nil
local function Tooltip(feature)
	local text = feature.tooltip and L[feature.tooltip]
	local function Note()
		local conflict = ns.ConflictOf(feature.key)
		if not conflict then
			return text
		end
		local note = RED_FONT_COLOR:WrapTextInColorCode(L["%s already does this, so it is off here."]:format(conflict))
		return text and text .. "\n\n" .. note or note
	end
	if InputUtil.IsGamepadUIEnabled() or #(feature.conflicts or {}) == 0 then
		return Note()
	end
	return Note
end

---@param category SettingsCategoryMixin
---@param feature CFFeature
local function AddSetting(category, feature)
	-- A row that is just a button: a link to one of the game's own settings pages, with no switch of ours.
	if feature.buttonOnly then
		Settings.RegisterInitializer(
			category,
			Secure(CreateSettingsButtonInitializer)(
				L[feature.name],
				L[feature.buttonText or "Open"],
				feature.button,
				Tooltip(feature),
				false
			)
		)
		return
	end
	local setting = Settings.RegisterAddOnSetting(
		category,
		ns.SettingVariable(feature.key),
		feature.key,
		ns.db,
		Settings.VarType.Boolean,
		L[feature.name],
		feature.default
	)
	local initializer = Secure(Settings.CreateCheckboxInitializer)(setting, nil, Tooltip(feature))
	if not InputUtil.IsGamepadUIEnabled() then
		initializer:AddModifyPredicate(function()
			return not ns.ConflictOf(feature.key)
		end)
	end
	Settings.RegisterInitializer(category, initializer)
end

-- The page and the headings on it, in the order players see them. A feature names its category (`Chat`) and heading
-- (`section`) in English; a missing pair fails tools/repo_rules.py and the settings spec.
local LAYOUT = {
	{ "Chat", { "Names and links", "Messages", "Whispers" } },
}

ns.Init(function()
	local category = Settings.RegisterVerticalLayoutCategory("Natter Forever")
	local sections = {}
	for _, feature in ipairs(ns.features) do
		sections[feature.section] = sections[feature.section] or {}
		table.insert(sections[feature.section], feature)
	end
	for _, page in ipairs(LAYOUT) do
		for _, section in ipairs(page[2]) do
			local features = sections[section]
			if features then
				-- A heading is ForeverCore's, registered through the same secure delegate as the rows.
				ForeverCore.SettingsSections.Register(category, L[section])
				for _, feature in ipairs(features) do
					AddSetting(category, feature)
				end
			end
		end
	end
	Settings.RegisterAddOnCategory(category)
	-- Another addon's settings may have changed since login. Not with the gamepad UI on: its navigation pushes and
	-- pops input bindings as this panel and its rows show and hide, and a blocked gamepad call has been reported after
	-- backing out of the AddOns settings. Conflicts are still read at login and as addons load.
	SettingsPanel:HookScript("OnShow", function()
		if not InputUtil.IsGamepadUIEnabled() then
			ns.RefreshConflicts()
		end
	end)

	local function Open()
		ForeverCore.OpenSettingsPanel(category:GetID())
	end
	SLASH_NATTERFOREVER1 = "/natterforever"
	-- `/natterforever report` shows the report to copy into a bug report; `/natterforever issue` opens the issue writer.
	-- Anything else opens the settings.
	local function Slash(message)
		local command = strtrim(message or ""):lower()
		if ns.core.Report.Command(command) then
			return
		end
		Open()
	end
	SlashCmdList.NATTERFOREVER = function(message)
		ns.core.SafeCall("slash command", Slash, message)
	end
	-- The minimap's addon compartment calls this by name (## AddonCompartmentFunc).
	NatterForever_OnAddonCompartmentClick = Open
end)

local _, ns = ...

-- The game loads this addon when ForeverCore is absent, but an older ForeverCore still loads. ForeverCore's
-- interface version stays at 1 while it adds members, so a core is out of date when a member this addon calls is
-- missing, never because of a version comparison. The settings page's headings use SettingsSections (ForeverCore
-- 1.12.0), which arrived after API 1, so a core without it stops the addon here, before UI/Settings.lua fails on the
-- first heading. Register, OpenSettingsPanel and the optional Credits module are feature-detected where they are
-- used. The warning itself is Core/ForeverRequire.lua, shared by every Forever addon: one line on screen, never a chat
-- message, naming the addon to update and never ForeverCore.
local ready = ForeverCore ~= nil
	and type(ForeverCore.Register) == "function"
	and type(ForeverCore.OpenSettingsPanel) == "function"
	and type(ForeverCore.SettingsSections) == "table"
	and type(ForeverCore.SettingsSections.Register) == "function"

-- UI/Settings.lua's slash words; the pin gate (forever_tools.require_slash) keeps the two lists equal. A stopped
-- addon still answers them with the line that names the fix, as its addon compartment entry does.
ns.Slash = { key = "NATTERFOREVER", "/natterforever" }

ns.ForeverRequire(ready, ns.Slash)

-- Run from the repository root: luajit tests/art_spec.lua
-- Art.lua on its own, with a stub C_Texture.GetAtlasInfo and a stub texture: an atlas's markup takes its width from
-- that aspect.
local SIZES = { wide = { 209, 46 }, tall = { 16, 18 } }
local env = setmetatable({
	C_Texture = {
		GetAtlasInfo = function(atlas)
			local size = SIZES[atlas]
			return size and { width = size[1], height = size[2] }
		end,
	},
}, { __index = _G })
local ns = {}
setfenv(assert(loadfile("UI/Art.lua")), env)("NatterForever", ns)
local Art = ns.Art

assert(Art.Markup("tall", 16) == "|A:tall:16:14|a", "the width from the aspect")
assert(Art.Markup("unknown", 14) == "|A:unknown:14:14|a", "an unknown atlas is square")
print("art: markup keeps the atlas's aspect")

-- luacheck: read globals scenario ADDON
-- Core flow: the player turns a chat fix on, reloads, and finds it still on with the saved value.
local function Namespace(sim)
	local ns
	for _, entry in ipairs(sim.loader.addons) do
		if entry.name == ADDON then
			ns = entry.ns
		end
	end
	return assert(ns, "Natter Forever loaded")
end

scenario("A chat option survives a reload", function(sim)
	dofile("tests/sim/forever_core.lua").install(sim)
	local G = sim.G
	sim:login()
	local ns = Namespace(sim)
	assert(ns.db.chatWebLinks == false, "the option starts off")
	ns.db.chatWebLinks = true
	assert(G.NatterForeverDB.chatWebLinks == true, "the row writes the saved variable")

	sim = sim:reload()
	ns = Namespace(sim)
	assert(ns.db.chatWebLinks == true, "a reload keeps the option on")
	assert(G.NatterForeverDB.chatWebLinks == true, "the saved value is the one the player chose")
	assert(G.NatterForeverDB.chatShortNames == false, "an option never turned on stays off")
	sim:expectNoErrors(ADDON)
end)

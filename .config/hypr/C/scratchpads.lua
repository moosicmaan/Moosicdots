--  -------------------------------------------------
---- SCRATCHPANS ----
--  -------------------------------------------------

---- LOAD MODS ----
local vars = require("C.vars")
local MOD = vars.MOD

---- SCRATCH RULES ----
local workspace_programs = {
	["special:S-term"] = { vars.my_term .. " --app-id=Sterm" },
	["special:S-files"] = { vars.my_term .. " --app-id=Sfiles yazi" },
	["special:S-monitor"] = { vars.my_term .. " --app-id=Smonitor btop" },
	["special:S-moosic"] = { vars.my_term .. " --app-id=Smoosic pianobar" },
	["special:S-audio"] = { vars.my_term .. " --app-id=Saudio wiremix" },
	["special:S-bluet"] = { vars.my_term .. " --app-id=Sbluet bluetui" },
	["special:S-kbd"] = { "Vial" },
	["special:S-notes"] = { "obsidian" },
	["special:S-pass"] = { "qtpass" },
}
hl.on("workspace.created", function(ws)
	if not ws.is_empty then
		return
	end
	-- use programs associated with window id by default
	local program = ws.id and workspace_programs[tostring(ws.id)] or workspace_programs[ws.name]
	if program == nil then
		return
	end
	local cmd, provided_rules = table.unpack(program)
	-- shallow-copy the rules table so we can add the workspace to it
	local rules = {}
	if provided_rules ~= nil then
		for k, v in provided_rules do
			rules[k] = v
		end
	end
	-- force program to open on desired workspace, even if focus is moved to another
	-- workspace before the program window appears
	rules.workspace = (ws.id and tostring(ws.id) or ws.name) .. " silent"
	-- run it!
	hl.exec_cmd(cmd, rules)
end)

hl.window_rule({
	match = {
		class = "qtpass",
	},
	border_size = 1,
	-- dim_around = true,
	float = true,
	center = true,
	size = { 800, 100 },
})
hl.window_rule({
	match = {
		class = "obsidian",
	},
	border_size = 4,
	-- dim_around = true,
	float = true,
	center = true,
	size = { 1800, 1000 },
})
hl.window_rule({
	match = {
		class = "Vial",
	},
	-- border_size = 4,
	dim_around = true,
	float = true,
	center = true,
	size = { 1800, 1000 },
})
hl.window_rule({
	match = {
		class = "Sterm",
	},
	-- border_size = 4,
	dim_around = true,
	float = true,
	center = true,
	size = { 1400, 1000 },
})
hl.window_rule({
	match = {
		class = "Sfiles",
	},
	-- border_size = 4,
	dim_around = true,
	float = true,
	center = true,
	size = { 1700, 900 },
})
hl.window_rule({
	match = {
		class = "Smonitor",
	},
	-- border_size = 4,
	dim_around = true,
	float = true,
	center = true,
	size = { 1500, 900 },
})
hl.window_rule({
	match = {
		class = "Saudio",
		"Sbluet",
	},
	-- border_size = 4,
	dim_around = true,
	float = true,
	center = true,
	size = { 900, 500 },
})
hl.window_rule({
	match = {
		class = "Sbluet",
	},
	-- border_size = 4,
	dim_around = true,
	float = true,
	center = true,
	size = { 900, 500 },
})
hl.window_rule({
	match = {
		class = "Smoosic",
	},
	-- border_size = 4,
	dim_around = true,
	float = true,
	center = true,
	size = { 900, 300 },
})

---- SCRATCH BINDS ----
hl.bind(MOD .. " + ALT + k", hl.dsp.workspace.toggle_special("S-pass"), { description = "Pass scratchpad" })
hl.bind(MOD .. " + ALT + d", hl.dsp.workspace.toggle_special("S-term"), { description = "Terminal scratchpad" })
hl.bind(MOD .. " + ALT + h", hl.dsp.workspace.toggle_special("S-files"), { description = "File browser scratchpad" })
hl.bind(MOD .. " + ALT + s", hl.dsp.workspace.toggle_special("S-monitor"), { description = "Monitor scratchpad" })
hl.bind(MOD .. " + ALT + m", hl.dsp.workspace.toggle_special("S-moosic"), { description = "Music scratchpad" })
hl.bind(MOD .. " + ALT + x", hl.dsp.workspace.toggle_special("S-audio"), { description = "Audio scratchpad" })
hl.bind(MOD .. " + ALT + b", hl.dsp.workspace.toggle_special("S-bluet"), { description = "Bluetooth scratchped" })
hl.bind(MOD .. " + ALT + v", hl.dsp.workspace.toggle_special("S-kbd"), { description = "Keyboard config scratchpad" })
hl.bind(MOD .. " + ALT + o", hl.dsp.workspace.toggle_special("S-notes"), { description = "Notetaking scratchpad" })
hl.bind(MOD .. " + ALT + j", hl.dsp.workspace.toggle_special("magic"), { description = "Toggle magic scratchped" })
hl.bind(MOD .. " + SHIFT + j", hl.dsp.window.move({ workspace = "special:magic" }), { description = "Move to magic" })

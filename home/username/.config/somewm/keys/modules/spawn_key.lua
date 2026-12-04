local keyboard = require("awful.keyboard")
local key = require("awful.key")
local spawn = require("awful.spawn")

local env = require("env")

local terminal = env.terminal
local launcher = env.launcher
local super = env.super

-- apps spawn
keyboard.append_global_keybindings({
	key({ super }, "Return", function()
		spawn(terminal)
	end, { description = "spawn a terminal", group = "basic" }),

	key({ super }, "h", function()
		spawn.with_shell(launcher)
	end, { description = "spawn a launcher", group = "basic" }),
	key({ super, "Shift" }, "r", awesome.restart, { description = "spawn a launcher", group = "basic" }),
})

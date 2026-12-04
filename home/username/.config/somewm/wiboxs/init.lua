local awful = require("awful")
local keyboard = require("awful.keyboard")
local key = require("awful.key")

local set_powerbox = require(... .. ".powerbox")
local set_focuspopup = require(... .. ".focuspopup")
local set_dashboard = require(... .. ".dashboard")

awful.screen.connect_for_each_screen(function(s)
	s.powerbox = set_powerbox(s)
	s.client_popup = set_focuspopup(s)
	s.dashboard = set_dashboard(s)
end)

keyboard.append_global_keybindings({
	key({ "Mod4" }, "e", function()
		if awful.screen.focused().powerbox then
			awful.screen.focused().powerbox.visible = not awful.screen.focused().powerbox.visible
		end
	end),
	{ description = "toggle box", group = "wibox" },
	key({ "Mod4" }, "f", function()
		if awful.screen.focused().dashboard then
			awful.screen.focused().dashboard.visible = not awful.screen.focused().dashboard.visible
		end
	end),
	{ description = "toggle box", group = "wibox" },
})

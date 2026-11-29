local wibox = require("wibox")
local keyboard = require("awful.keyboard")
local key = require("awful.key")
local awful = require("awful")
local gears = require("gears")
local beautiful = require("beautiful")
local naughty = require("naughty")

local icon_part = require("env").home .. "/.config/somewm/config/icons/"

local init_box = require("config.wiboxs.rounded_retangle_wibox")

local shutdown = wibox.widget({
	image = gears.color.recolor_image(icon_part .. "shutdown.svg", beautiful.bg_urgent),
	resize = true,
	widget = wibox.widget.imagebox,
})
local reboot = wibox.widget({
	image = gears.color.recolor_image(icon_part .. "reboot.svg", beautiful.fg_focus),
	resize = true,
	widget = wibox.widget.imagebox,
})
local sleep = wibox.widget({
	image = gears.color.recolor_image(icon_part .. "sleep.svg", beautiful.fg_focus),
	resize = true,
	widget = wibox.widget.imagebox,
})
local logout = wibox.widget({
	image = gears.color.recolor_image(icon_part .. "logout.svg", beautiful.fg_focus),
	resize = true,
	widget = wibox.widget.imagebox,
})

local function bgtest(widget)
	return wibox.widget({
		wibox.container.place(widget),
		top = 24,
		bottom = 24,
		left = 8,
		right = 8,
		widget = wibox.container.margin,
	})
end

local layout = wibox.widget({
	{
		widget = bgtest(shutdown),
	},
	{
		widget = bgtest(reboot),
	},
	{
		widget = bgtest(sleep),
	},
	{
		widget = bgtest(logout),
	},
	layout = wibox.layout.flex.horizontal,
})

local popup_grabber = awful.keygrabber({
	stop_key = "Escape",
	stop_event = "press",
	stop_callback = function()
		if awful.screen.focused().powerbox then
			awful.screen.focused().powerbox.visible = false
		end
	end,
	keybindings = {
		awful.key({}, "Tab", function()
			naughty.notification({
				message = "shutdown",
			})
		end),
		awful.key({}, "space", function()
			naughty.notification({
				message = "shutdown",
			})
		end),
		awful.key({ "Mod4" }, "period", function()
			naughty.notification({
				message = "shutdown",
			})
		end),
	},
})

awful.screen.connect_for_each_screen(function(s)
	s.powerbox = init_box(s, 0.4, 0.3, 0.2, 0.4)
	s.powerbox.widget = layout
	s.powerbox:connect_signal("property::visible", function(w)
		if w.visible then
			popup_grabber:start()
		end
	end)
end)

keyboard.append_global_keybindings({
	key({ "Mod4" }, "e", function()
		if awful.screen.focused().powerbox then
			awful.screen.focused().powerbox.visible = not awful.screen.focused().powerbox.visible
		end
	end),
	{ description = "toggle box", group = "wibox" },
})

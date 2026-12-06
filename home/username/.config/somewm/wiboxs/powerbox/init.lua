local wibox = require("wibox")
local keyboard = require("awful.keyboard")
local key = require("awful.key")
local awful = require("awful")
local gears = require("gears")
local beautiful = require("beautiful")
local naughty = require("naughty")

local create_icon = require(... .. ".modules.powericons")

return function(s)
	local powerbox = wibox({
		visible = false,
		ontop = true,
		screen = s,
		x = s.geometry.width * 0.25,
		y = s.geometry.height * 0.4,
		width = s.geometry.width * 0.5,
		height = s.geometry.height * 0.2,

		shape = gears.shape.rounded_rect,

		opacity = 0.95,
		bg = beautiful.bg_normal or "#222222",
		border_width = beautiful.border_width or 2,
		border_color = beautiful.border_color_active or "#535d6c",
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
			awful.key({}, "1", function()
				awful.spawn("systemctl poweroff", false)
			end),
			awful.key({}, "2", function()
				awful.spawn("systemctl reboot", false)
			end),
			awful.key({}, "3", function()
				awful.screen.focused().powerbox.visible = false
				awful.spawn("systemctl suspend", false)
			end),
			awful.key({}, "4", function()
				awesome.quit()
			end),
		},
	})

	powerbox:setup({
		create_icon("shutdown.svg", beautiful.red),
		create_icon("reboot.svg"),
		create_icon("sleep.svg"),
		create_icon("logout.svg"),
		layout = wibox.layout.flex.horizontal,
	})

	powerbox:connect_signal("property::visible", function(w)
		if w.visible then
			popup_grabber:start()
		else
			popup_grabber:stop()
		end
	end)

	return powerbox
end

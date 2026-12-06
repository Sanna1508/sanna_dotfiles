local awful = require("awful")
local gears = require("gears")
local dpi = require("beautiful.xresources").apply_dpi
local beautiful = require("beautiful")

return {
	{
		id = "global",
		rule = {},
		properties = {
			focus = awful.client.focus.filter,
			raise = true,
			screen = awful.screen.preferred,
			placement = awful.placement.no_overlap + awful.placement.no_otitle_change_countscreen,
		},
	},

	{
		id = "rounded",
		rule = {},
		except = { maximized = true },
		properties = {
			shape = function(cr, w, h)
				gears.shape.rounded_rect(cr, w, h, dpi(beautiful.dpi_rounded_corner))
			end,
		},
	},
}

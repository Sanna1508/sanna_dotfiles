local awful = require("awful")
local keyboard = require("awful.keyboard")
local key = require("awful.key")
local beautiful = require("beautiful")
local gears = require("gears")
local wibox = require("wibox")

-- local brightness = require(... .. ".modules.brightness")
local clock = require(... .. ".modules.clock")
local volume = require(... .. ".modules.volume")

return function(s)
	local dashboard = wibox({
		visible = false,
		ontop = true,
		screen = s,
		x = s.geometry.width * 0.25,
		y = s.geometry.height * 0.1,
		width = s.geometry.width * 0.5,
		height = s.geometry.height * 0.8,

		shape = gears.shape.rounded_rect,

		opacity = 0.95,
		bg = beautiful.bg_normal or "#222222",
		border_width = beautiful.border_width or 2,
		border_color = beautiful.border_color_active or "#535d6c",
	})

	dashboard:setup({
		{
			widget = clock,
		},
		{
			widget = clock,
		},
		{
			volume,
			bg = "#FFFFFF",
			widget = wibox.container.background,
			-- col_span = 2,
		},
		column_count = 2,
		row_count = 3,
		expand = true,
		homogeneous = false,
		layout = wibox.layout.grid,
	})

	return dashboard
end

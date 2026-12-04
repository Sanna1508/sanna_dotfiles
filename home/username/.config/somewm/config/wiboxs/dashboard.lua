local awful = require("awful")
local keyboard = require("awful.keyboard")
local key = require("awful.key")
local wibox = require("wibox")
local gears = require("gears")

local init_box = require("config.wiboxs.rounded_retangle_wibox")

local brightness = require("config.widgets.brightness")
local clock = require("config.widgets.clock")
local volume = require("config.widgets.volume_widget")

-- init layout
local layout = wibox.widget({
	{
		widget = clock,
	},
	{
		brightness,
		bg = "#123534",
		widget = wibox.container.background,
	},
	{
		widget = clock,
	},
	{
		widget = volume,
		col_span = 2,
	},
	column_count = 3,
	row_count = 3,
	expand = true,
	homogeneous = false,
	layout = wibox.layout.grid,
})

-- init a dashboard per screen
awful.screen.connect_for_each_screen(function(s)
	s.dashboard = init_box(s, 0.5, 0.25, 0.9, 0.05, nil, true)
	s.dashboard.widget = layout
end)

-- keybinding to visible
keyboard.append_global_keybindings({
	key({ "Mod4" }, "f", function()
		if awful.screen.focused().dashboard then
			awful.screen.focused().dashboard.visible = not awful.screen.focused().dashboard.visible
		end
	end),
	{ description = "toggle box", group = "wibox" },
})

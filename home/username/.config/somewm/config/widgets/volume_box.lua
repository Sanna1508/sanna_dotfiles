local awful = require("awful")
local spawn = require("awful.spawn")
local wibox = require("wibox")
local gears = require("gears")
local beautiful = require("beautiful")
local naughty = require("naughty")

local max_value = 100
local value = 25

local slider = wibox.widget({
	bar_shape = gears.shape.rounded_rect,
	bar_height = 3,
	bar_color = beautiful.border_color,
	handle_color = beautiful.bg_normal,
	handle_shape = gears.shape.circle,
	handle_border_color = beautiful.border_color,
	handle_border_width = 1,
	value = value,
	widget = wibox.widget.slider,
})

local bar = wibox.widget({
	max_value = max_value,
	value = value,
	paddings = 1,
	border_width = 1,
	border_color = beautiful.border_color,
	widget = wibox.widget.progressbar,
})

local slidebar = wibox.widget({
	slider,
	bar,
	layout = wibox.layout.stack,
})

function slidebar:value(new_value)
	if new_value then
		value = new_value
		slider.value = value
		bar.value = value
	end
	return value
end

slidebar:connect_signal("update_needed", function(new_value)
	-- something
end)

return slidebar

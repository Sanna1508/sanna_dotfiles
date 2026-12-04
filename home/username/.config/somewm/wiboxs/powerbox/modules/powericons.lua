local wibox = require("wibox")
local keyboard = require("awful.keyboard")
local key = require("awful.key")
local awful = require("awful")
local gears = require("gears")
local beautiful = require("beautiful")
local naughty = require("naughty")

local icon_dir = gears.filesystem.get_configuration_dir() .. "config/icons/"

local function init_widget(image_link, color, dir)
	return wibox.widget({
		image = gears.color.recolor_image(dir .. image_link, color or beautiful.fg_normal),
		resize = true,
		widget = wibox.widget.imagebox,
	})
end

local function containering(widget)
	return wibox.widget({
		wibox.container.place(widget),
		top = 24,
		bottom = 24,
		left = 8,
		right = 8,
		widget = wibox.container.margin,
	})
end

-- image_link suchas shutdown.svg, reboot.svg, ...
return function(image_link, color, dir)
	dir = dir or icon_dir
	if image_link and gears.filesystem.file_readable(dir .. image_link) then
		return containering(init_widget(image_link, color, dir))
	end
end

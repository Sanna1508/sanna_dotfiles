local awful = require("awful")
local wibox = require("wibox")
local beautiful = require("beautiful")

return wibox.widget({
	{
		wibox.widget.textclock(" %H:%M:%S ", 1),
		margins = 6,
		widget = wibox.container.margin,
	},
	widget = wibox.container.place,
})

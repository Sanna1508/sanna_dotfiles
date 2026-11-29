local awful = require("awful")
local spawn = require("awful.spawn")
local wibox = require("wibox")
local gears = require("gears")
local beautiful = require("beautiful")
local naughty = require("naughty")

local sliderbar = require("config.widgets.volume_box")

--- create a volume iconn box
local icon_dir = gears.filesystem.get_configuration_dir() .. "config/icons/"

local volume_icons = { "volume-x.svg", "volume-none.svg", "volume-low.svg", "volume-high.svg" }

local vol_box = wibox.widget({
	image = gears.color.recolor_image(icon_dir .. volume_icons[1], beautiful.fg_focus),
	resize = true,
	forced_height = 18,
	widget = wibox.widget.imagebox,
})

function vol_box:change_volume_icon(i, color)
	color = color or beautiful.fg_focus
	self.image = gears.color.recolor_image(icon_dir .. volume_icons[i], color)
	self:emit_signal("widget::redraw_needed")
end

vol_box:connect_signal("button::press", function()
	spawn("pactl set-sink-mute @DEFAULT_SINK@ toggle") -- click the icon to toggle mute
end)

-- update_vol function
local function update_vol(new_vol)
	awful.spawn.easy_async_with_shell(
		"pactl get-sink-volume @DEFAULT_SINK@ && pactl get-sink-mute @DEFAULT_SINK@",
		function(stdout)
			local cur_vol = tonumber(stdout:match("(%d+)%%"))
			if new_vol and cur_vol ~= new_vol then
				cur_vol = new_vol
			end
			local mute_status = (stdout:match("Mute:%s*(%a+)") == "yes") -- expect bool

			if mute_status then
				vol_box:change_volume_icon(1)
			elseif cur_vol <= 30 then
				vol_box:change_volume_icon(2)
			elseif cur_vol <= 60 then
				vol_box:change_volume_icon(3)
			elseif cur_vol <= 90 then
				vol_box:change_volume_icon(4)
			elseif cur_vol <= 100 then
				vol_box:change_volume_icon(4, beautiful.red)
			else
				vol_box:change_volume_icon(4, beautiful.red)
				awful.spawn("pactl set-sink-volume @DEFAULT_SINK@ 100%")
			end
		end
	)
end

-- run at start
update_vol()
-- listen the sink update
awful.spawn.with_line_callback("pactl subscribe", {
	stdout = function(output)
		if output:match("Event 'change' on sink") then
			update_vol()
			-- naughty.notification({
			-- 	message = tostring(output),
			-- })
		end
	end,
})

return wibox.widget({
	vol_box,
	margins = 6,
	widget = wibox.container.margin,
})

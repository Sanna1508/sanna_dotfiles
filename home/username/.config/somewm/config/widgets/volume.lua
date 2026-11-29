local awful = require("awful")
local spawn = require("awful.spawn")
local wibox = require("wibox")
local gears = require("gears")
local beautiful = require("beautiful")
local naughty = require("naughty")

local container = require("config.widgets.container_a")

local icon_dir = gears.filesystem.get_configuration_dir() .. "config/icons/"

local istimerended = false
local volume_icons = { "volume-x.svg", "volume-none.svg", "volume-low.svg", "volume-high.svg" }

-- delayed timer for not making lag
local timer = gears.timer({
	timeout = 0.05,
	autostart = true,
	single_shot = true,
	callback = function()
		istimerended = true
	end,
})

-- get a basic imagebox
local volume_icon_box = wibox.widget({
	image = gears.color.recolor_image(icon_dir .. volume_icons[1], "#FFFFFF"),
	resize = true,
	forced_height = 18,
	widget = wibox.widget.imagebox,
})

local function change_volume_icon(i)
	volume_icon_box.image = gears.color.recolor_image(icon_dir .. volume_icons[i], "#FFFFFF")
	volume_icon_box:emit_signal("widget::redraw_needed")
end

-- get basic slider
local volume_slider = wibox.widget({
	bar_shape = gears.shape.rounded_rect,
	bar_border_color = beautiful.bg_normal,
	-- bar_border_width = 1,
	bar_height = 5,
	bar_color = beautiful.border_color,
	handle_color = beautiful.fg_normal,
	handle_shape = gears.shape.circle,
	handle_border_color = beautiful.border_color,
	handle_width = 30,
	value = 25,
	maximum = 100,
	widget = wibox.widget.slider,
})

-- local volume_progressbar = wibox.widget({
-- 	max_value = 100,
-- 	value = 25,
-- 	forced_height = 15,
-- 	color = beautiful.fg_normal,
-- 	widget = wibox.widget.progressbar,
-- })

-- local volume_test = wibox.widget({
-- 	-- {
-- 	-- 	volume_progressbar,
-- 	-- 	widget = wibox.container.margin,
-- 	-- },
-- 	{
-- 		volume_slider,
-- 		widget = wibox.container.margin,
-- 	},
-- 	layout = wibox.layout.stack,
-- })

-- return the current volume (int 0 to 100)
local function get_vol()
	awful.spawn.easy_async("pactl get-sink-volume @DEFAULT_SINK@", function(stdout)
		local current_vol = tonumber(stdout:match("(%d+)%%"))
		if current_vol then
			return current_vol
		end
	end)
end

-- update new volume
local function update_vol(new_vol)
	if get_vol() ~= new_vol then
		spawn("pactl set-sink-volume @DEFAULT_SINK@ " .. tostring(new_vol) .. "%")
	end
end

local function update_slider(new_val)
	volume_slider.value = new_val
end

-- update volume_icon_box
local function update_volume_icon_box()
	awful.spawn.easy_async("pactl get-sink-mute @DEFAULT_SINK@", function(stdout)
		local status = stdout:match("Mute:%s*(%a+)")
		if status == "yes" then
			change_volume_icon(1)
		else
			if get_vol() < 30 then
				change_volume_icon(2)
			else
				if get_vol() < 60 then
					change_volume_icon(3)
				else
					change_volume_icon(4)
				end
			end
		end
	end)
end

local function toggle_mute_state()
	spawn("pactl set-sink-mute @DEFAULT_SINK@ toggle")
end

volume_slider:connect_signal("property::value", function(slider)
	if istimerended then
		local new_vol = slider.value
		update_vol(new_vol)
		istimerended = false
	else
		timer:start()
	end
end)

volume_icon_box:connect_signal("button::press", function()
	toggle_mute_state()
	update_volume_icon_box()
end)

update_slider(get_vol() or 75)
update_volume_icon_box()

local volume_widget = wibox.widget({
	{
		{
			{
				volume_icon_box,
				margins = 4,
				widget = wibox.container.margin,
			},
			bg = beautiful.fg_normal,
			shape = gears.shape.circle,
			widget = wibox.container.background,
		},
		widget = wibox.container.place,
	},
	{
		volume_slider,
		left = 8,
		widget = wibox.container.margin,
	},
	layout = wibox.layout.ratio.horizontal,
})
volume_widget:set_ratio(1, 0.15)
volume_widget:set_ratio(2, 0.85)

return wibox.widget({
	volume_widget,
	margins = 6,
	widget = wibox.container.margin,
})

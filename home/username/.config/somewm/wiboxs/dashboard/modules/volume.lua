local awful = require("awful")
local spawn = require("awful.spawn")
local wibox = require("wibox")
local gears = require("gears")
local beautiful = require("beautiful")
local naughty = require("naughty")

local prefer_height = 32
local prefer_width = 32

--- create a volume iconn box
local icon_dir = gears.filesystem.get_configuration_dir() .. "config/icons/"

local volume_icons = { "volume-x.svg", "volume-none.svg", "volume-low.svg", "volume-high.svg" }

local vol_box = wibox.widget({
	image = gears.color.recolor_image(icon_dir .. volume_icons[1], beautiful.fg_focus),
	resize = true,
	valign = true,
	halign = true,
	-- auto_dpi = true,
	-- dpi = 18,
	horizontal_fit_policy = "fit",
	widget = wibox.widget.imagebox,
	buttons = {
		awful.button({}, 1, function()
			spawn("pactl set-sink-mute @DEFAULT_SINK@ toggle", false) -- click the icon to toggle mute
		end),
		awful.button({}, 3, function()
			spawn("pactl set-sink-volume @DEFAULT_SINK@ +10%", false)
		end),
		awful.button({}, 5, function()
			spawn("pactl set-sink-volume @DEFAULT_SINK@ +5%", false)
		end),
		awful.button({}, 4, function()
			spawn("pactl set-sink-volume @DEFAULT_SINK@ -5%", false)
		end),
	},
})

function vol_box:change_volume_icon(i, color)
	color = color or beautiful.fg_focus
	self.image = gears.color.recolor_image(icon_dir .. volume_icons[i], color)
	self:emit_signal("widget::redraw_needed")
end

-- create volume bar
local volume_bar = wibox.widget({
	max_value = 100,
	value = 50,
	shape = gears.shape.rounded_bar,
	border_width = 0,
	color = beautiful.fg_focus,
	background_color = beautiful.overlay,
	widget = wibox.widget.progressbar,
	buttons = {
		awful.button({}, 5, function()
			spawn("pactl set-sink-volume @DEFAULT_SINK@ +5%", false)
		end),
		awful.button({}, 4, function()
			spawn("pactl set-sink-volume @DEFAULT_SINK@ -5%", false)
		end),
	},
})

function volume_bar:change_volume_bar(value)
	if value then
		self.value = value
	end
end
function volume_bar:change_volume_color(color)
	self.color = color or beautiful.fg_focus
end

-- volume_bar:connect_signal("button::press", function(_, lx, _, button, _, widget)
-- 	local pos_x = math.floor(lx * 100 / widget.width)
-- 	if button == 1 then
-- 		spawn("pactl set-sink-volume @DEFAULT_SINK@ " .. tostring(pos_x) .. "%", false)
-- 	end
-- end)

-- update_vol function
local function update_vol()
	spawn.easy_async_with_shell(
		"pactl get-sink-volume @DEFAULT_SINK@ && pactl get-sink-mute @DEFAULT_SINK@",
		function(stdout)
			local cur_vol = tonumber(stdout:match("(%d+)%%"))
			local mute_status = (stdout:match("Mute:%s*(%a+)") == "yes") -- expect bool

			if mute_status then
				vol_box:change_volume_icon(1, beautiful.base)
			elseif cur_vol > 100 then
				vol_box:change_volume_icon(4, beautiful.red)
				spawn("pactl set-sink-volume @DEFAULT_SINK@ 100%", false) -- cause update_vol(), but just for 1 time
			elseif cur_vol >= 90 then
				vol_box:change_volume_icon(4, beautiful.red)
			elseif cur_vol >= 60 then
				vol_box:change_volume_icon(4)
			elseif cur_vol >= 30 then
				vol_box:change_volume_icon(3)
			else
				vol_box:change_volume_icon(2)
			end
			if cur_vol >= 90 then
				volume_bar:change_volume_color(beautiful.red)
			else
				volume_bar:change_volume_color()
			end
			volume_bar:change_volume_bar(cur_vol)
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

-- layouting
local volume_widget = wibox.widget({
	{
		{
			{
				{
					{
						-- vol_box,
						widget = wibox.container.place,
					},
					border_width = 4,
					border_color = beautiful.overlay,
					border_strategy = "inner",
					bg = beautiful.overlay,
					shape = gears.shape.circle,
					widget = wibox.container.background,
				},
				width = 32,
				widget = wibox.container.constraint,
			},
			bg = "#000000",
			widget = wibox.container.background,
			col_span = 1,
		},

		{
			volume_bar,
			widget = wibox.container.place,
			col_span = 3,
		},
		-- {
		-- 	volume_bar,
		-- 	widget = wibox.container.place,
		-- 	col_span = 6,
		-- },
		column_count = 10,
		row_count = 1,
		-- expand = true,
		homogeneous = true,
		layout = wibox.layout.grid,
	},
	height = 32,
	widget = wibox.container.constraint,
})
-- volume_widget:set_ratio(1, 0.1)
-- volume_widget:set_ratio(2, 0.5)

return volume_widget

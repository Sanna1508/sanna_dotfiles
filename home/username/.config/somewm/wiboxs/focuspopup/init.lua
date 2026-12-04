local wibox = require("wibox")
local gears = require("gears")
local beautiful = require("beautiful")

local textbox = require(... .. ".modules.client_info")

return function(s)
	local focus_popup = wibox({
		visible = false,
		ontop = true,
		screen = s,
		x = s.geometry.width * 0.4,
		y = s.geometry.height * 0.75,
		width = s.geometry.width * 0.2,
		height = s.geometry.height * 0.1,

		shape = gears.shape.rounded_rect,

		opacity = 0.95,
		bg = beautiful.bg_normal or "#222222",
		border_width = beautiful.border_width or 2,
		border_color = beautiful.border_color_active or "#535d6c",
	})

	focus_popup.timer = gears.timer({
		timeout = 0.75,
		auto_start = false,
		single_shot = true,
		callback = function()
			focus_popup.visible = not focus_popup.visible
		end,
	})

	focus_popup:setup({
		textbox:set_client_text_box(nil),
		layout = wibox.layout.flex.horizontal,
	})

	client.connect_signal("focus", function(c)
		textbox:set_client_text_box(c)
		if focus_popup.timer.started == true then
			focus_popup.timer:again()
		else
			focus_popup.timer:start()
			focus_popup.visible = not focus_popup.visible
		end
	end)

	return focus_popup
end

local awful = require("awful")

local env = require("env")

local super = env.super

client.connect_signal("request::default_mousebindings", function()
	awful.mouse.append_client_mousebindings({
		awful.button({}, 1, function(c)
			if c.focusable == true then
				c:activate({ context = "mouse_click" })
			end
		end),
		awful.button({ super }, 1, function(c)
			if c.focusable == true then
				c:activate({ context = "mouse_click", action = "mouse_move" })
			end
		end),
		awful.button({ super }, 3, function(c)
			if c.focusable == true then
				c:activate({ context = "mouse_click", action = "mouse_resize" })
			end
		end),

		-- test carousel
		-- awful.button({ super }, 4, function()
		-- 	awful.client.focus.bydirection("left")
		-- end),
		-- awful.button({ super }, 5, function()
		-- 	awful.client.focus.bydirection("right")
		-- end),
	})
end)

local awful = require("awful")
local keyboard = require("awful.keyboard")
local key = require("awful.key")

local env = require("env")

local super = env.super

-- client behaviors
keyboard.append_global_keybindings({
	key({ super }, "Tab", function()
		awful.client.focus.byidx(1)
	end, { description = "focus the next client", group = "basic" }),
})

-- layout behaviors
keyboard.append_client_keybindings({
	key({ super }, "Left", function()
		-- awful.layout.suit.carousel.move_column(-1)
		awful.client.focus.bydirection("left")
		-- awful.layout.suit.carousel.adjust_column_width(-0.05)
	end),
	key({ super }, "Right", function()
		-- awful.layout.suit.carousel.move_column(1)
		awful.client.focus.bydirection("right")
		-- awful.layout.suit.carousel.adjust_column_width(0.05)
	end),
})

-- tag behaviors
keyboard.append_global_keybindings({
	key({
		modifiers = { super },
		keygroup = "numrow",
		on_press = function(index)
			local screen = awful.screen.focused()
			local tag = screen.tags[index]
			if tag then
				tag:view_only()
			end
		end,
	}),
	key({
		modifiers = { super, "Shift" },
		keygroup = "numrow",
		on_press = function(index)
			local c = client.focus
			if c then
				local tag = c.screen.tags[index]
				if tag then
					c:move_to_tag(tag)
				end
			end
		end,
	}),
})

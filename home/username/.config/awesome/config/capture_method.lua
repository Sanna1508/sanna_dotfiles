-- Screenshots through awful.screenshot.
--
--   Print                  capture the focused client
--   Super + Print          capture the screen under the mouse
--   Shift + Super + Print  capture a region selected with the mouse
--                          (left button drag, release saves; Escape or the
--                          right button cancels)
--
-- Saved to `$HOME` as `Screenshot-<date>.png` by awful.screenshot itself; set
-- `directory` / `prefix` / `file_name` in the args to change that.
--
-- Load it at the end of rc.lua:
--   require("config.capture_method")   -- placed in config/
--   dofile(<path>/capture_method.lua)  -- anywhere else

local awful = require("awful")
local naughty = require("naughty")

local super = "Mod4" -- same as `vars.super` in config/variables.lua

local function saved_screenshot(args)
	local ss = awful.screenshot(args)

	local function notify(self)
		naughty.notification({
			title = self.file_name,
			message = "Screenshot saved",
			icon = self.surface,
			icon_size = 128,
		})
	end

	-- The interactive snipper only saves once the selection is released, so
	-- nothing exists to notify about until "file::saved".
	if args.auto_save_delay > 0 or args.interactive then
		ss:connect_signal("file::saved", notify)
	else
		notify(ss)
	end
	return ss
end

awful.keyboard.append_global_keybindings({
	group = "screenshot",

	awful.key({}, "Print", function()
		if client.focus then
			saved_screenshot({ auto_save_delay = 0, client = client.focus })
		end
	end, { description = "screenshot the focused client" }),

	awful.key({ super }, "Print", function()
		saved_screenshot({ auto_save_delay = 0, screen = mouse.screen })
	end, { description = "screenshot the screen under the mouse" }),

	awful.key({ super, "Shift" }, "Print", function()
		saved_screenshot({ auto_save_delay = 0, interactive = true })
	end, { description = "screenshot a region selected with the mouse" }),
})

local awful = require("awful")
local keyboard = require("awful.keyboard")
local key = require("awful.key")
local spawn = require("awful.spawn")
local screenshot = require("awful.screenshot")
local naughty = require("naughty")

local env = require("env")

local super = env.super

local send_to_phone = false
keyboard.append_global_keybindings({
	key({ super, "Shift" }, "Print", function()
		send_to_phone = not send_to_phone
		naughty.notification({
			title = "Screenshot",
			message = (send_to_phone and "enable" or "disable") .. " send screenshot to Phonefake",
		})
	end),

	-- Screenshot --
	key({}, "Print", function()
		local ss = screenshot({
			interactive = true,
			directory = env.home .. "/Pictures/Screenshots/",
		})

		ss:connect_signal("file::saved", function(_, file_path)
			if send_to_phone then
				spawn.with_shell("wl-copy < " .. file_path .. " && kdeconnect-cli -n Phonefake --share " .. file_path)
				naughty.notification({
					title = "Screenshot",
					message = "saved screenshot and sent to Phonefake",
				})
			else
				spawn.with_shell("wl-copy < " .. file_path)
				naughty.notification({
					title = "Screenshot",
					message = "saved screenshot",
				})
			end
		end)

		ss:refresh()
	end),

	-- Recording --
	key({ super }, "Print", function()
		spawn.with_shell(os.getenv("HOME") .. "/.local/bin/ffmpeg_recorder.sh")
	end),
})

-- audio (requires wpctl from wireplumber)
keyboard.append_global_keybindings({
	key({
		modifiers = {},
		key = "XF86AudioRaiseVolume",
		on_press = function()
			spawn("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+")
		end,
		description = "raise volume",
		group = "audio",
	}),
	key({
		modifiers = {},
		key = "XF86AudioLowerVolume",
		on_press = function()
			spawn("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-")
		end,
		description = "lower volume",
		group = "audio",
	}),
	key({
		modifiers = {},
		key = "XF86AudioMute",
		on_press = function()
			spawn("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle")
		end,
		description = "mute output",
		group = "audio",
	}),
})

-- brightness (requires brightnessctl)
keyboard.append_global_keybindings({
	key({
		modifiers = {},
		key = "XF86MonBrightnessUp",
		on_press = function()
			spawn("brightnessctl set 10%+")
		end,
		description = "raise brightness",
		group = "brightness",
	}),
	key({
		modifiers = { super },
		key = "XF86MonBrightnessUp",
		on_press = function()
			spawn("brightnessctl set 40%")
		end,
		description = "set brightness 40%",
		group = "brightness",
	}),
	key({
		modifiers = {},
		key = "XF86MonBrightnessDown",
		on_press = function()
			spawn("brightnessctl set 10%-")
		end,
		description = "lower brightness",
		group = "brightness",
	}),
	key({
		modifiers = { super },
		key = "XF86MonBrightnessDown",
		on_press = function()
			spawn("brightnessctl set 0%")
		end,
		description = "turnoff brightness",
		group = "brightness",
	}),
})

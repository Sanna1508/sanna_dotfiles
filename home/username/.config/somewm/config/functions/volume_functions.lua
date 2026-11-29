local spawn = require("awful.spawn")
local naughty = require("naughty")

local vol_function = {}

vol_function.get_vol = function()
	local current_vol
	spawn.easy_async_with_shell("wpctl get-volume @DEFAULT_AUDIO_SINK@", function(stdout)
		-- current_vol = tonumber(stdout:match("(%d+)%%")) or current_vol
		naughty.notification({
			message = stdout,
		})
		current_vol = stdout
	end)
	return current_vol
end

vol_function.set_vol = function(new_vol)
	if vol_function.get_vol() ~= new_vol then
		spawn("pactl set-sink-volume @DEFAULT_SINK@ " .. tostring(new_vol) .. "%")
	end
end

vol_function.get_mute = function()
	local status
	spawn.easy_async("pactl get-sink-mute @DEFAULT_SINK@", function(stdout)
		status = stdout:match("Mute:%s*(%a+)")
	end)
	return status
end

return vol_function

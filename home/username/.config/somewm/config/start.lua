local spawn = require("awful.spawn")

-- run on awesome startup, not hot reload
awesome.connect_signal("startup", function()
	spawn("kdeconnectd", false)
	spawn("fcitx5 fcitx5", false)
	spawn("copyq --start-server")
	spawn("wlsunset -S 6:30 -s 17:30 -t 5000 -T 6500", false)

	-- some portals
	spawn("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1 &", false)
	spawn("/usr/lib/xdg-desktop-portal-termfilechooser -r &", false)
end)

local spawn = require("awful.spawn")

awesome.connect_signal("startup", function()
	spawn.with_shell("setxkbmap -layout us -variant dvorak")
	spawn("picom -b")
	spawn("kdeconnectd", false)
	spawn("fcitx5 fcitx5", false)
	spawn("copyq --start-server")

	-- some portals
	spawn("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1 &", false)
	spawn("/usr/lib/xdg-desktop-portal-termfilechooser -r &", false)
end)

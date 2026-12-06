local awful = require("awful")

return {
	{
		id = "zen",
		rule = { class = "^zen$" },
		properties = {
			tag = "browser",
			carousel_column_width = 1,
			-- maximized = true,
			title_change_count = 0,
		},
		callback = function(c)
			c.spawn_time = os.time()
			local t = awful.tag.find_by_name(awful.screen.focused(), "browser")
			if not t.selected then
				awful.tag.viewtoggle(t)
			end
			c:connect_signal("property::name", function()
				if
					c.name
					and (c.name:match("^Extension: %(Bitwarden Password Manager%)") or c.name:match("^Page Info —"))
				then
					c.maximized = false
					c.floating = true
					c.width = 600
					c.height = 650
					awful.placement.centered(c)
				end
				c.title_change_count = c.title_change_count + 1
			end)
		end,
	},
}

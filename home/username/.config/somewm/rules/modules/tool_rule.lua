local awful = require("awful")

return {
	-- showmethekey
	{
		id = "showmethekey",
		rule = { class = "^one.alynx.showmethekey$", name = "^Floating%sWindow" },
		properties = {
			floating = true,
			ontop = true,
			sticky = true,
			focusable = false,
			placement = awful.placement.bottom_right,
			border_width = 0,
		},
	},
	-- gnome polkit
	{
		id = "gnome polkit",
		rule = { name = "^Authenticate$" },
		properties = {
			ontop = true,
			placement = awful.placement.centered,
			width = 706,
			height = 221,
			-- border_width = 0,
		},
	},

	-- System tool
	{
		id = "system tool",
		rule_any = { class = { "^nmtui$", "^bluetui$", "^btop$" } },
		properties = {
			tag = "system",
			floating = true,
			placement = awful.placement.centered,
		},
		callback = function()
			local t = awful.tag.find_by_name(awful.screen.focused(), "system")
			if not t.selected then
				awful.tag.viewtoggle(t)
			end
		end,
	},
}

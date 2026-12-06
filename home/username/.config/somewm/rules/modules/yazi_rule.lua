local awful = require("awful")

return {
	{
		id = "yazi",
		rule = { class = "^yazi$" },
		properties = {
			tag = "file",
			animation = {
				appear = "scale",
				disappear = "fade",
			},
		},
		callback = function()
			local t = awful.tag.find_by_name(awful.screen.focused(), "file")
			if not t.selected then
				awful.tag.viewtoggle(t)
			end
		end,
	},

	{
		id = "yazi_portal",
		rule = { class = "^portal$" },
		properties = {
			floating = true,
			placement = awful.placement.centered,
			animation = {
				appear = "scale",
				disappear = "fade",
			},
		},
	},
	-- Ricing
	{
		id = "yazi",
		rule = { class = "^yazi_ricing$" },
		properties = {
			tag = "rice",
			animation = {
				appear = "scale",
				disappear = "fade",
			},
		},
	},
}

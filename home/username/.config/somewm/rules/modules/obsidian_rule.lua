local awful = require("awful")

return {
	{
		id = "obsidian_main",
		rule_any = { class = { "^md.obsidian.Obsidian$" } },
		except = { class = "^md.obsidian.Obsidian$", name = "^Obsidian$" },
		properties = {
			tag = "note",
			maximized = true,
		},
		callback = function()
			local t = awful.tag.find_by_name(awful.screen.focused(), "note")
			if not t.selected then
				awful.tag.viewtoggle(t)
			end
		end,
	},
	{
		id = "obsidian_vault_popup",
		rule = { class = "^md.obsidian.Obsidian$", name = "^Obsidian$" },
		properties = {
			tag = "note",
			maximized = false,
			placement = awful.placement.centered,
		},
	},
}

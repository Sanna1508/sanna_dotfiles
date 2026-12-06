local awful = require("awful")

return {
	{
		id = "games",
		rule_any = { class = { "^io.github.elyprismlauncher.ElyPrismLauncher$", "^com.usebottles.bottles$" } },
		properties = {
			tag = "game",
			maximized = false,
			placement = awful.placement.centered,
		},
		callback = function()
			local t = awful.tag.find_by_name(awful.screen.focused(), "game")
			if not t.selected then
				awful.tag.viewtoggle(t)
			end
		end,
	},
	-- pineconemc popup
	{
		id = "pineconemc popup",
		rule = { class = "^io.github.elyprismlauncher.ElyPrismLauncher$", name = "^Please wait..." },
		properties = {
			maximized = false,
			height = 600,
			placement = awful.placement.centered,
		},
	},
	-- bottles popup
	{
		id = "bottles popup",
		rule_any = { class = { "^bottles$" }, name = { "^Launch Options$" } },
		properties = {
			maximized = false,
			placement = awful.placement.centered,
		},
	},
}

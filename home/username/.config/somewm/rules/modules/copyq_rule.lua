local awful = require("awful")

return {
	{
		id = "yazi_portal",
		rule = { class = "^com.github.hluk.copyq$" },
		properties = {
			floating = true,
			width = 500,
			height = 600,
			placement = awful.placement.centered,
			animation = {
				appear = "scale",
				disappear = "fade",
			},
		},
	},
}

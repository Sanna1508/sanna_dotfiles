local ruled = require("ruled")
local gears = require("gears")

local global_rule = require(... .. ".modules.global_rule")
local browser_rule = require(... .. ".modules.browser_rule")
local kitty_rule = require(... .. ".modules.kitty_rule")
local yazi_rule = require(... .. ".modules.yazi_rule")
local obsidian_rule = require(... .. ".modules.obsidian_rule")
local games_rule = require(... .. ".modules.games_rule")
local tool_rule = require(... .. ".modules.tool_rule")
local copyq_rule = require(... .. ".modules.copyq_rule")

ruled.client.connect_signal("request::rules", function()
	ruled.client.append_rules(
		gears.table.join(
			global_rule,
			browser_rule,
			kitty_rule,
			yazi_rule,
			obsidian_rule,
			games_rule,
			tool_rule,
			copyq_rule
		)
	)
end)

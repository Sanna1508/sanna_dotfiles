local cairo = require("lgi").cairo
local beautiful = require("beautiful")
local gears = require("gears")

local fg = beautiful.bg_urgent
local bg = beautiful.bg_normal

local img = cairo.ImageSurface(cairo.Format.ARGB32, 80, 80)
local cr = cairo.Context(img)

cr:set_line_width(80 / 18)

cr:set_source(gears.color(bg))
cr:rectangle(0, 0, 80, 80)
cr:fill()

if fg then
	cr:set_source(gears.color(fg))
end
cr:new_path()
cr:move_to(40, 5)
cr:line_to(30, 5)
cr:line_to(10, 25)
cr:line_to(0, 25)
cr:line_to(0, 55)
cr:line_to(10, 55)
cr:line_to(30, 75)
cr:line_to(40, 75)
cr:close_path()
cr:move_to(40, 5)
-- cr:set_tolerance(0.1)
-- cr:set_antialias("default")
-- cr:set_fill_rule("winding")
cr:fill_preserve()
----------------------
cr:new_path()
cr:move_to(46.5, 31.5)
cr:line_to(55.5, 40)
cr:line_to(46.5, 49)
cr:line_to(53.5, 56.5)
cr:line_to(62.5, 47)
cr:line_to(71.5, 56.5)
cr:line_to(78.5, 49)
cr:line_to(69.5, 40)
cr:line_to(78.5, 31.5)
cr:line_to(71.5, 24)
cr:line_to(62.5, 33)
cr:line_to(53.5, 24)
cr:close_path()
cr:move_to(46.5, 31.5)
cr:set_tolerance(0.1)
cr:fill_preserve()
----------------------
return img

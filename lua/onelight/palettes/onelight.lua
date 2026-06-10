local hsluv = require("onelight.utils").hsluv_to_hex

local c = {
  none = "NONE",
  syntax = {},
  ui = {},
  term = {},
  icon = {},
}

--------------------------------
-- syntax
--------------------------------
c.syntax.red = hsluv(12, 100, 31)
c.syntax.blue = hsluv(249, 99, 33)
c.syntax.green = hsluv(115, 100, 35)
c.syntax.yellow = hsluv(281, 99, 32)
c.syntax.purple = hsluv(327, 99, 35)
c.syntax.cyan = hsluv(182, 99, 36)
c.syntax.orange = hsluv(25, 100, 41)

c.syntax.text = hsluv(0, 0, 33)
c.syntax.comment = hsluv(229, 9, 60)
c.syntax.mute = hsluv(229, 9, 60)

--------------------------------
-- ui
--------------------------------
c.ui.red = hsluv(13, 92, 50)
c.ui.blue = hsluv(251, 95, 57)
c.ui.green = hsluv(123, 96, 62)
c.ui.yellow = hsluv(44, 100, 68)
c.ui.purple = hsluv(271, 93, 61)
c.ui.cyan = hsluv(154, 95, 65)
c.ui.orange = hsluv(28, 98, 62)

c.ui.accent = hsluv(271, 93, 38)

c.ui.tabline = hsluv(248, 6, 89)
c.ui.winbar = hsluv(227, 7, 65)
c.ui.tool = hsluv(265, 6, 94)
c.ui.base = hsluv(192, 2, 97)
c.ui.inactive_base = hsluv(192, 1, 92)
c.ui.statusline = hsluv(248, 6, 89)
c.ui.split = hsluv(235, 5, 92)
c.ui.float = hsluv(235, 3, 89)
c.ui.title = hsluv(271, 93, 38)
c.ui.border = hsluv(271, 93, 38)
c.ui.current_line = hsluv(192, 1, 92)
c.ui.scrollbar = hsluv(271, 93, 38)
c.ui.selection = hsluv(235, 9, 92)
c.ui.menu_selection = hsluv(235, 9, 92)
c.ui.highlight = hsluv(248, 5, 87)
c.ui.none_text = hsluv(236, 5, 74)
c.ui.text = hsluv(192, 1, 48)
c.ui.text_active = hsluv(236, 5, 28)
c.ui.text_inactive = hsluv(225, 5, 72)
c.ui.text_match = hsluv(244, 13, 8)

c.ui.prompt = hsluv(265, 6, 94)

--------------------------------
-- terminal
--------------------------------
c.term.black = hsluv(248, 6, 89)
c.term.bright_black = hsluv(248, 2, 75) 

c.term.red = hsluv(12, 100, 31)
c.term.bright_red = hsluv(12, 82, 42)

c.term.green = hsluv(115, 100, 35)
c.term.bright_green = hsluv(112, 87, 51)

c.term.yellow = hsluv(281, 99, 32)
c.term.bright_yellow = hsluv(284, 91, 44)

c.term.blue = hsluv(115, 100, 35)
c.term.bright_blue = hsluv(112, 87, 51)

c.term.purple = hsluv(327, 99, 35)
c.term.bright_purple = hsluv(324, 89, 47)

c.term.cyan = hsluv(182, 99, 36)
c.term.bright_cyan = hsluv(184, 89, 51) 

c.term.white = hsluv(192, 1, 48)
c.term.bright_white = hsluv(192, 1, 52) 

c.term.background = hsluv(192, 2, 97)
c.term.foreground = hsluv(192, 1, 48)


--------------------------------
--- Icons
--------------------------------
c.icon.c = hsluv(227, 73, 60)
c.icon.css = hsluv(242, 80, 69)
c.icon.deb = hsluv(254, 75, 74)
c.icon.docker = hsluv(217, 44, 31)
c.icon.html = hsluv(8, 56, 66)
c.icon.jpeg = hsluv(292, 74, 64)
c.icon.jpg = hsluv(292, 74, 64)
c.icon.js = hsluv(62, 54, 83)
c.icon.jsx = hsluv(226, 73, 60)
c.icon.kt = hsluv(143, 56, 75)
c.icon.lock = hsluv(87, 96, 77)
c.icon.lua = hsluv(235, 77, 62)
c.icon.mp3 = hsluv(299, 56, 71)
c.icon.mp4 = hsluv(263, 61, 68)
c.icon.out = hsluv(248, 16, 72)
c.icon.png = hsluv(292, 74, 64)
c.icon.py = hsluv(254, 76, 75)
c.icon.rb = hsluv(355, 100, 66)
c.icon.robots = hsluv(248, 16, 72)
c.icon.rpm = hsluv(7, 94, 75)
c.icon.rs = hsluv(36, 48, 72)
c.icon.toml = hsluv(127, 87, 68)
c.icon.ts = hsluv(227, 73, 60)
c.icon.ttf = hsluv(248, 16, 72)
c.icon.vue = hsluv(143, 56, 75)
c.icon.woff = hsluv(248, 16, 72)
c.icon.woff2 = hsluv(248, 16, 72)
c.icon.zip = hsluv(71, 98, 86)
c.icon.md = hsluv(227, 73, 60)
c.icon.pkg = hsluv(299, 56, 71)

return c;

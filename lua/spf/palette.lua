-- SPF palette: raw colors, from the shared theme file (spf/shared:
-- ~/.config/spf/theme.json) with baked-in fallbacks. The single source of hex
-- values for the theme.
local p = require("spf.shared").palette

return {
  black = p("normal", "black") or "#1a1614", --  hsl(20 13% 9%)
  white = p("normal", "white") or "#ebdbb2", --  hsl(43 59% 81%)
  red = p("normal", "red") or "#c88484", --  hsl(0 38% 65%)
  yellow = p("normal", "yellow") or "#c0c587", --  hsl(65 35% 65%)
  green = p("normal", "green") or "#7b9d80", --  hsl(129 15% 55%)
  cyan = p("normal", "cyan") or "#7096a9", --  hsl(200 25% 55%)
  blue = p("normal", "blue") or "#899fd2", --  hsl(222 45% 68%)
  magenta = p("normal", "magenta") or "#c494db", --  hsl(280 50% 72%)
  orange = p("normal", "orange") or "#dba270", --  hsl(28 60% 65%)
  rose = p("normal", "rose") or "#e892b1", --  hsl(338 65% 74%)

  bright_black = p("bright", "black") or "#756157", --  hsl(20 15% 40%)
  bright_white = p("bright", "white") or "#f6eedb", --  hsl(43 59% 91%)
  bright_red = p("bright", "red") or "#dea1a1", --  hsl(0 48% 75%)
  bright_yellow = p("bright", "yellow") or "#d2d6a9", --  hsl(65 35% 75%)
  bright_green = p("bright", "green") or "#a7beaa", --  hsl(128 15% 70%)
  bright_cyan = p("bright", "cyan") or "#9fb9c6", --  hsl(200 25% 70%)
  bright_blue = p("bright", "blue") or "#a2b8eb", --  hsl(222 65% 78%)
  bright_magenta = p("bright", "magenta") or "#ddaff4", --  hsl(280 75% 82%)
  bright_orange = p("bright", "orange") or "#e5bd99", --  hsl(28 60% 75%)
  bright_rose = p("bright", "rose") or "#f5b8ce", --  hsl(338 75% 84%)
  bright_gold = p("bright", "gold") or "#a38e5c", --  hsl(42 28% 50%)

  dark_green = p("ui", "diff_add") or "#1b271e", --  hsl(135 18% 13%)
  dark_yellow = p("ui", "diff_change") or "#241b00", --  hsl(45 100% 7%)
  dark_red = p("ui", "diff_delete") or "#2a1313", --  hsl(0 38% 12%)
  dark_blue = p("ui", "diff_text") or "#0e1423", --  hsl(223 43% 10%)
  strong_green = p("ui", "diff_add_text") or "#2a4631", --  hsl(135 25% 22%)

  primary_accent_foreground = p("ui", "primary_accent_foreground") or "#a8948a", --  hsl(20 15% 60%)
  primary_accent_background = p("ui", "primary_accent_background") or "#221c19", --  hsl(20 15% 12%)
  secondary_accent_foreground = p("ui", "secondary_accent_foreground") or "#a8948a", --  hsl(20 15% 60%)
  secondary_accent_background = p("ui", "secondary_accent_background") or "#382e29", --  hsl(20 15% 19%)
  tertiary_accent_foreground = p("ui", "tertiary_accent_foreground") or "#221c19", --  hsl(20 15% 12%)
  tertiary_accent_background = p("ui", "tertiary_accent_background") or "#a8948a", --  hsl(20 15% 60%)
  cursorline = p("ui", "cursor_line") or "#221c19", --  hsl(20 15% 12%)
  visual_selection = p("ui", "visual_selection") or "#333333", --  hsl(0 0% 20%)
}

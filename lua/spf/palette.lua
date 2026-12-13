-- SPF palette: raw colors, from the shared theme file (spf/shared:
-- ~/.config/spf/theme.json) with baked-in fallbacks. The single source of hex
-- values for the theme.
local p = require("spf.shared").palette

return {
  black = p("normal", "black") or "#191410", --  oklch(19.6% 0.011 61)
  white = p("normal", "white") or "#e9dab6", --  oklch(89.1% 0.050 88)
  red = p("normal", "red") or "#cb8781", --  oklch(69.1% 0.085 25)
  yellow = p("normal", "yellow") or "#c7bc7c", --  oklch(78.9% 0.084 100)
  green = p("normal", "green") or "#83b384", --  oklch(72% 0.085 145)
  cyan = p("normal", "cyan") or "#78c0bf", --  oklch(76% 0.072 195)
  blue = p("normal", "blue") or "#86a7d2", --  oklch(72% 0.073 255)
  magenta = p("normal", "magenta") or "#a690c0", --  oklch(69% 0.073 305)
  orange = p("normal", "orange") or "#d7a178", --  oklch(75% 0.085 58)
  rose = p("normal", "rose") or "#de9ebc", --  oklch(76.9% 0.085 350)

  bright_black = p("bright", "black") or "#877366", --  oklch(57.1% 0.032 55)
  bright_white = p("bright", "white") or "#f5eedc", --  oklch(95% 0.025 89)
  bright_red = p("bright", "red") or "#e69f99", --  oklch(77% 0.086 25)
  bright_yellow = p("bright", "yellow") or "#e1d695", --  oklch(87% 0.084 100)
  bright_green = p("bright", "green") or "#9ccd9c", --  oklch(80.1% 0.085 145)
  bright_cyan = p("bright", "cyan") or "#91dad9", --  oklch(84% 0.073 195)
  bright_blue = p("bright", "blue") or "#9fc1ec", --  oklch(80.1% 0.072 255)
  bright_magenta = p("bright", "magenta") or "#bfa9da", --  oklch(77% 0.073 305)
  bright_orange = p("bright", "orange") or "#f2ba90", --  oklch(83% 0.085 58)
  bright_rose = p("bright", "rose") or "#f9b7d6", --  oklch(84.9% 0.086 349)

  dark_green = p("ui", "diff_add") or "#233323", --  oklch(30.2% 0.035 145)
  dark_yellow = p("ui", "diff_change") or "#322e19", --  oklch(29.9% 0.035 99)
  dark_red = p("ui", "diff_delete") or "#422522", --  oklch(30.1% 0.045 26)
  dark_blue = p("ui", "diff_text") or "#534c24", --  oklch(41.4% 0.059 100)
  strong_green = p("ui", "diff_add_text") or "#2d452e", --  oklch(36.3% 0.049 145)

  primary_accent_foreground = p("ui", "primary_accent_foreground") or "#ab9383", --  oklch(68% 0.037 56)
  primary_accent_background = p("ui", "primary_accent_background") or "#231d18", --  oklch(23.6% 0.013 62)
  secondary_accent_foreground = p("ui", "secondary_accent_foreground") or "#ab9383", --  oklch(68% 0.037 56)
  secondary_accent_background = p("ui", "secondary_accent_background") or "#2e2621", --  oklch(27.6% 0.015 54)
  tertiary_accent_foreground = p("ui", "tertiary_accent_foreground") or "#231d18", --  oklch(23.6% 0.013 62)
  tertiary_accent_background = p("ui", "tertiary_accent_background") or "#ab9383", --  oklch(68% 0.037 56)
  cursorline = p("ui", "cursor_line") or "#231d18", --  oklch(23.6% 0.013 62)
  selected_item = p("ui", "selected_item_background") or "#443932", --  oklch(35.4% 0.020 54)
  visual_selection = p("ui", "visual_selection") or "#392f29", --  oklch(31.4% 0.018 53)
  focus = p("ui", "focus") or "#9a8556", --  oklch(62.5% 0.069 86)

  -- Heading bands: the browns' ladder in six even steps, H1 to H6
  heading_1_background = p("ui", "heading_1_background") or "#443932", --  oklch(35.4% 0.020 54)
  heading_2_background = p("ui", "heading_2_background") or "#3d332d", --  oklch(33.0% 0.018 53)
  heading_3_background = p("ui", "heading_3_background") or "#372d28", --  oklch(30.7% 0.017 48)
  heading_4_background = p("ui", "heading_4_background") or "#302822", --  oklch(28.4% 0.016 59)
  heading_5_background = p("ui", "heading_5_background") or "#29221d", --  oklch(25.8% 0.014 58)
  heading_6_background = p("ui", "heading_6_background") or "#231d18", --  oklch(23.6% 0.013 62)
}

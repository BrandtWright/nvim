-- SPF style primitives: named, reusable styles built from the palette. The
-- middle layer between raw colors and semantic groups -- groups in
-- spf/groups/* link to these by name (e.g. DiagnosticVirtualTextError =
-- "red_on_black"), where the theme has no concept for the group; where it has
-- one, the group takes the concept's colors itself (spf/concepts).
local colors = require("spf.palette")

return {
  bold = { bold = true },
  underline = { underline = true },
  italic = { italic = true },

  white = { fg = colors.white },
  bright_white = { fg = colors.bright_white },

  black_on_black = { fg = colors.black, bg = colors.black },

  bright_black = { fg = colors.bright_black },
  -- PmenuBorder: the menu's border on the menu's own background
  bright_black_on_secondary_accent = { fg = colors.bright_black, bg = colors.secondary_accent_background },
  bright_black_bold = { bold = true, fg = colors.bright_black },
  bright_black_strikethrough = { strikethrough = true, fg = colors.bright_black },

  red = { fg = colors.red },
  red_on_black = { fg = colors.red, bg = colors.black },
  red_undercurl = { undercurl = true, fg = colors.red },
  bright_red = { fg = colors.bright_red },

  orange = { fg = colors.orange },
  bright_orange = { fg = colors.bright_orange },

  yellow = { fg = colors.yellow },
  yellow_on_black = { fg = colors.yellow, bg = colors.black },
  yellow_italic = { italic = true, fg = colors.yellow },
  yellow_undercurl = { undercurl = true, fg = colors.yellow },

  green = { fg = colors.green },
  green_on_black = { fg = colors.green, bg = colors.black },
  bright_green = { fg = colors.bright_green },
  green_undercurl = { undercurl = true, fg = colors.green },

  cyan = { fg = colors.cyan },
  bright_cyan = { fg = colors.bright_cyan },

  blue = { fg = colors.blue },
  blue_on_black = { fg = colors.blue, bg = colors.black },
  bright_blue = { fg = colors.bright_blue },
  blue_undercurl = { undercurl = true, fg = colors.blue },

  magenta = { fg = colors.magenta },
  magenta_on_black = { fg = colors.magenta, bg = colors.black },
  bright_magenta = { fg = colors.bright_magenta },
  magenta_undercurl = { undercurl = true, fg = colors.magenta },

  rose = { fg = colors.rose },

  -- Folded
  primary_accent = {
    fg = colors.primary_accent_foreground,
    bg = colors.primary_accent_background,
  },

  -- Cursor, StatusLineTerm
  tertiary_accent = {
    fg = colors.tertiary_accent_foreground,
    bg = colors.tertiary_accent_background,
  },

  nothing_on_visual = { bg = colors.visual_selection },
  nothing_on_cursorline = { bg = colors.cursorline },
  nothing_on_black = { bg = colors.black },
}

-- Diagnostic groups -> primitives.           see :help diagnostic-highlights
-- c(concept): a theme concept's colors (spf/concepts), set on the group itself.
local c = require("spf.concepts").get

return {
  -- hl-DiagnosticError
  DiagnosticError = c("error"),
  -- hl-DiagnosticVirtualTextError
  DiagnosticVirtualTextError = "red_on_black",
  -- hl-DiagnosticVirtualLinesError
  DiagnosticVirtualLinesError = "DiagnosticError",
  -- hl-DiagnosticFloatingError
  DiagnosticFloatingError = "DiagnosticError",
  -- hl-DiagnosticSignError
  DiagnosticSignError = "DiagnosticVirtualTextError",
  -- hl-DiagnosticUnderlineError
  DiagnosticUnderlineError = "red_undercurl",

  -- hl-DiagnosticWarn
  DiagnosticWarn = c("warning"),
  -- hl-DiagnosticVirtualTextWarn
  DiagnosticVirtualTextWarn = "yellow_on_black",
  -- hl-DiagnosticVirtualLinesWarn
  DiagnosticVirtualLinesWarn = "DiagnosticWarn",
  -- hl-DiagnosticFloatingWarn
  DiagnosticFloatingWarn = "DiagnosticWarn",
  -- hl-DiagnosticSignWarn
  DiagnosticSignWarn = "DiagnosticWarn",
  -- hl-DiagnosticUnderlineWarn
  DiagnosticUnderlineWarn = "yellow_undercurl",

  -- hl-DiagnosticInfo
  DiagnosticInfo = c("info"),
  -- hl-DiagnosticVirtualTextInfo
  DiagnosticVirtualTextInfo = "blue_on_black",
  -- hl-DiagnosticVirtualLinesInfo
  DiagnosticVirtualLinesInfo = "DiagnosticInfo",
  -- hl-DiagnosticFloatingInfo
  DiagnosticFloatingInfo = "DiagnosticInfo",
  -- hl-DiagnosticSignInfo
  DiagnosticSignInfo = "DiagnosticInfo",
  -- hl-DiagnosticUnderlineInfo
  DiagnosticUnderlineInfo = "blue_undercurl",

  -- hl-DiagnosticHint
  DiagnosticHint = c("hint"),
  -- hl-DiagnosticVirtualTextHint
  DiagnosticVirtualTextHint = "magenta_on_black",
  -- hl-DiagnosticVirtualLinesHint
  DiagnosticVirtualLinesHint = "DiagnosticHint",
  -- hl-DiagnosticFloatingHint
  DiagnosticFloatingHint = "DiagnosticHint",
  -- hl-DiagnosticSignHint
  DiagnosticSignHint = "DiagnosticHint",
  -- hl-DiagnosticUnderlineHint
  DiagnosticUnderlineHint = "magenta_undercurl",

  -- hl-DiagnosticOk
  DiagnosticOk = c("success"),
  -- hl-DiagnosticVirtualTextOk
  DiagnosticVirtualTextOk = "green_on_black",
  -- hl-DiagnosticVirtualLinesOk
  DiagnosticVirtualLinesOk = "DiagnosticOk",
  -- hl-DiagnosticFloatingOk
  DiagnosticFloatingOk = "DiagnosticOk",
  -- hl-DiagnosticSignOk
  DiagnosticSignOk = "DiagnosticOk",
  -- hl-DiagnosticUnderlineOk
  DiagnosticUnderlineOk = "green_undercurl",

  -- hl-DiagnosticDeprecated
  DiagnosticDeprecated = "bright_black_strikethrough",
  -- hl-DiagnosticUnnecessary
  DiagnosticUnnecessary = "bright_black",
}

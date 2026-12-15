-- Other common groups some plugins/colorschemes expect.
-- c(concept): a theme concept's colors (spf/concepts), set on the group itself.
local c = require("spf.concepts").get

return {
  -- Some colorschemes and plugins use these (Normal)
  diffAdded = c("added"),
  diffChanged = c("changed"),
  diffRemoved = c("removed"),
  diffFile = {},
  diffNewFile = {},
  diffLine = {},

  -- snacks.nvim's pickers: the current row is the chosen row in a list, as in
  -- the completion menu (PmenuSel), dmenu and the terminal's lists
  SnacksPickerListCursorLine = c("selected_item"),

  -- snacks.nvim's dashboard is UI, so its colours are the UI's, not code's:
  -- the keys to press in the UI's one accent, their icons dim, the text body
  -- text; the header (Yoda) green
  SnacksDashboardKey = c("focus"),
  SnacksDashboardIcon = c("dim"),
  SnacksDashboardDesc = "Normal",
  SnacksDashboardFooter = "Normal",
  SnacksDashboardHeader = "green",

  -- noice.nvim's command line, for commands and searches alike: where your
  -- typing goes, so the UI's one accent
  NoiceCmdlinePopupBorder = c("focus"),
  NoiceCmdlinePopupTitle = c("focus"),
  NoiceCmdlineIcon = c("focus"),
  NoiceCmdlinePopupBorderSearch = "NoiceCmdlinePopupBorder",
  NoiceCmdlineIconSearch = "NoiceCmdlineIcon",
}

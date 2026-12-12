-- SPF concepts: what a color is for (the document, the selection, an error),
-- from the shared theme file's "concepts", with fallbacks from the palette.
-- A group in spf/groups/* that a concept fits takes its colors directly
-- (Visual = c("selection")); groups that follow another keep linking to it.
-- The theme's other programs use the same concepts, so they change together.
local colors = require("spf.palette")
local shared = require("spf.shared")

local M = {}

-- The concepts spf uses, as the theme defines them, in palette names: what each
-- falls back to without the theme file.
M.fallbacks = {
  document = { fg = colors.white, bg = colors.black },
  raised = { fg = colors.white, bg = colors.secondary_accent_background },
  dim = { fg = colors.bright_black },
  border = { fg = colors.bright_black },
  bar = { fg = colors.primary_accent_foreground, bg = colors.primary_accent_background },
  bar_inactive = { fg = colors.secondary_accent_foreground, bg = colors.secondary_accent_background },
  cursor_line = { bg = colors.cursorline },
  selection = { bg = colors.visual_selection },
  selected_item = { fg = colors.tertiary_accent_foreground, bg = colors.tertiary_accent_background },
  search_match = { fg = colors.black, bg = colors.yellow },
  current_match = { fg = colors.black, bg = colors.red },
  typing_match = { fg = colors.black, bg = colors.green },
  matching_bracket = { fg = colors.white, bg = colors.bright_black, style = "bold" },
  error = { fg = colors.red },
  warning = { fg = colors.yellow },
  info = { fg = colors.blue },
  hint = { fg = colors.magenta },
  success = { fg = colors.green },
  added = { fg = colors.green },
  changed = { fg = colors.yellow },
  removed = { fg = colors.red },
  added_line = { bg = colors.dark_green },
  changed_line = { bg = colors.dark_yellow },
  removed_line = { bg = colors.dark_red },
  changed_text = { bg = colors.dark_blue },
  added_text = { bg = colors.strong_green },
  heading_1 = { fg = colors.bright_red, style = "bold" },
  heading_2 = { fg = colors.red, style = "bold" },
  heading_3 = { fg = colors.bright_orange, style = "bold" },
  heading_4 = { fg = colors.orange },
  heading_5 = { fg = colors.bright_yellow },
  heading_6 = { fg = colors.yellow, style = "italic" },
  link = { fg = colors.blue },
  quote = { fg = colors.bright_gold },
  spelling = { fg = colors.red, style = "undercurl" },
  directory = { fg = colors.blue },
}

--- A concept as a highlight keyset. Pure: the theme file's concept (or nil)
--- over the fallback, part by part. A style sets its attribute; undercurl
--- colors only the line (sp), so the text keeps its own color.
---@param from_file { fg: string?, bg: string?, style: string? }|nil
---@param fallback { fg: string?, bg: string?, style: string? }
---@return table keyset for nvim_set_hl
M.keyset = function(from_file, fallback)
  from_file = from_file or {}
  local fg = from_file.fg or fallback.fg
  local bg = from_file.bg or fallback.bg
  local style = from_file.style or fallback.style
  local keyset = { fg = fg, bg = bg }
  if style == "undercurl" then
    keyset.fg = nil
    keyset.sp = fg
    keyset.undercurl = true
  elseif style == "bold" or style == "italic" or style == "underline" then
    keyset[style] = true
  end
  return keyset
end

--- A concept's colors, as a highlight keyset: the theme file's over the
--- fallback. Errors on a concept spf has no fallback for, so a typo in a group
--- file shows when the scheme loads.
---@param name string e.g. "selection"
---@return table keyset for nvim_set_hl
M.get = function(name)
  local fallback = M.fallbacks[name]
  if fallback == nil then
    error(string.format("spf: no concept %q", name), 2)
  end
  return M.keyset(shared.concept(name), fallback)
end

return M

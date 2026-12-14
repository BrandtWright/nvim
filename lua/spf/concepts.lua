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
  bar_unfocused = { fg = colors.bright_black, bg = colors.primary_accent_background },
  cursor_line = { bg = colors.cursorline },
  selection = { bg = colors.visual_selection },
  selected_item = { fg = colors.white, bg = colors.selected_item },
  search_match = { fg = colors.black, bg = colors.yellow },
  current_match = { fg = colors.black, bg = colors.red },
  typing_match = { fg = colors.black, bg = colors.green },
  matching_bracket = { fg = colors.bright_white, bg = colors.selected_item, style = "bold" },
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
  added_text = { fg = colors.bright_green, bg = colors.strong_green },
  focus = { fg = colors.focus },
  heading_1 = { fg = colors.white, bg = colors.heading_1_background, style = "bold italic" },
  heading_2 = { fg = colors.white, bg = colors.heading_2_background, style = "bold" },
  heading_3 = { fg = colors.white, bg = colors.heading_3_background },
  heading_4 = { fg = colors.white, bg = colors.heading_4_background },
  heading_5 = { fg = colors.white, bg = colors.heading_5_background },
  heading_6 = { fg = colors.white, bg = colors.heading_6_background },
  markup = { fg = colors.bright_black },
  code = { fg = colors.white, bg = colors.cursorline },
  link = { fg = colors.blue },
  quote = { fg = colors.bright_black, style = "italic" },
  spelling = { fg = colors.red, style = "undercurl" },
  directory = { fg = colors.blue },
}

--- A concept as a highlight keyset. Pure: the theme file's concept (or nil)
--- over the fallback, part by part. A style sets its attributes (one or more,
--- such as "bold italic"); undercurl colors only the line (sp), so the text
--- keeps its own color.
---@param from_file { fg: string?, bg: string?, style: string? }|nil
---@param fallback { fg: string?, bg: string?, style: string? }
---@return table keyset for nvim_set_hl
M.keyset = function(from_file, fallback)
  from_file = from_file or {}
  local fg = from_file.fg or fallback.fg
  local bg = from_file.bg or fallback.bg
  local style = from_file.style or fallback.style
  local keyset = { fg = fg, bg = bg }
  for attribute in (style or ""):gmatch("%S+") do
    if attribute == "undercurl" then
      keyset.fg = nil
      keyset.sp = fg
      keyset.undercurl = true
    elseif attribute == "bold" or attribute == "italic" or attribute == "underline" then
      keyset[attribute] = true
    end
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

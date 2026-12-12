-- SPF colorscheme.
--
-- Assembles the theme from its parts and applies it:
--   spf/palette      -- raw hex, from ~/.config/spf/theme.json with fallbacks
--   spf/primitives   -- named styles built from the palette
--   spf/concepts     -- the theme's concepts, from ~/.config/spf/theme.json
--   spf/groups/*     -- semantic group -> concept, primitive or group
--
-- colors/spf.lua is a thin entry that calls apply(); all the data lives here.
-- See :help group-name / highlight-groups / diagnostic-highlights /
-- treesitter-highlight-groups / lsp-highlight.

local M = {}

local function is_nonempty_table(x)
  return type(x) == "table" and next(x) ~= nil
end

-- Discover the group modules under spf/groups/ instead of hardcoding a list, so
-- adding, renaming, or splitting a section file needs no edit here. Searches the
-- whole runtimepath (so it works the same embedded in a config or installed as a
-- plugin), dedupes names that appear in more than one rtp root, and sorts for a
-- deterministic merge order. (Order isn't load-bearing -- links resolve lazily --
-- but a stable order keeps the duplicate-key warning predictable.)
---@return string[] section module names, e.g. { "diagnostic", "lsp", ... }
local function group_sections()
  local seen, names = {}, {}
  for _, path in ipairs(vim.api.nvim_get_runtime_file("lua/spf/groups/*.lua", true)) do
    local name = path:match("([^/\\]+)%.lua$")
    if name and name ~= "init" and not seen[name] then
      seen[name] = true
      names[#names + 1] = name
    end
  end
  table.sort(names)
  return names
end

-- Merge a section's group->target map into `links`. The old flat table let a
-- duplicate key silently win; warn instead so an accidental cross-section
-- redefinition is visible.
local function merge(links, section)
  for group, target in pairs(require("spf.groups." .. section)) do
    if links[group] ~= nil then
      vim.notify(string.format("spf: %q redefined in groups/%s", group, section), vim.log.levels.WARN)
    end
    links[group] = target
  end
end

--- Builds spf's source-of-truth tables without touching highlight state.
--- Returns { colors, highlights, links } -- the shape the specs inspect.
---@return { colors: table, highlights: table, links: table }
function M.build()
  local links = {}
  for _, section in ipairs(group_sections()) do
    merge(links, section)
  end
  return {
    colors = require("spf.palette"),
    highlights = require("spf.primitives"),
    links = links,
  }
end

--- Applies the colorscheme: clears existing highlights, paints the primitives
--- and links, and sets the 16 terminal colors. Returns the built tables so
--- `:colorscheme spf` (which ignores the value) and tests share one path.
---
--- Requires `termguicolors`: every primitive sets only gui fg/bg (no cterm
--- fallbacks), so spf only renders correctly in a true-color UI. options.lua
--- sets `termguicolors = true` globally.
---@return { colors: table, highlights: table, links: table }
function M.apply()
  -- spf is dark-only. Set `background` before `highlight clear`/`syntax reset`:
  -- changing `background` itself reseeds Neovim's default highlights, so doing it
  -- afterward would clobber what we paint. It also makes the many `{}` groups
  -- (which intentionally inherit core defaults) inherit the dark variants even if
  -- the user/terminal had `background=light`.
  vim.o.background = "dark"

  vim.cmd("highlight clear")
  vim.cmd("syntax reset")
  vim.g.colors_name = "spf"

  local theme = M.build()

  -- Concrete specs first, then links (links resolve lazily, so order between
  -- the two loops is not load-bearing).
  --
  -- Convention: an empty table (`{}`) in either map means "leave this group at
  -- Neovim's default" -- it is skipped here, NOT written as a cleared group. The
  -- name is still intentionally claimed (the groups/* files list `{}` entries as
  -- documentation of what spf deliberately doesn't override, and a real link may
  -- target such a name and let Neovim resolve it). To actually blank a group,
  -- give it an explicit spec like `{ fg = "NONE", bg = "NONE" }`.
  for group, keyset in pairs(theme.highlights) do
    if is_nonempty_table(keyset) then
      vim.api.nvim_set_hl(0, group, keyset)
    end
  end
  -- A group's entry is a link (a name), a concept's colors (a non-empty table,
  -- from spf/concepts), or `{}` (Neovim's default, above).
  for group, link in pairs(theme.links) do
    if type(link) == "string" and link ~= "" then
      vim.api.nvim_set_hl(0, group, { link = link, default = false })
    elseif is_nonempty_table(link) then
      vim.api.nvim_set_hl(0, group, link)
    end
  end

  local c = theme.colors
  vim.g.terminal_color_0 = c.black
  vim.g.terminal_color_1 = c.red
  vim.g.terminal_color_2 = c.green
  vim.g.terminal_color_3 = c.yellow
  vim.g.terminal_color_4 = c.blue
  vim.g.terminal_color_5 = c.magenta
  vim.g.terminal_color_6 = c.cyan
  vim.g.terminal_color_7 = c.white
  vim.g.terminal_color_8 = c.bright_black
  vim.g.terminal_color_9 = c.bright_red
  vim.g.terminal_color_10 = c.bright_green
  vim.g.terminal_color_11 = c.bright_yellow
  vim.g.terminal_color_12 = c.bright_blue
  vim.g.terminal_color_13 = c.bright_magenta
  vim.g.terminal_color_14 = c.bright_cyan
  vim.g.terminal_color_15 = c.bright_white

  return theme
end

return M

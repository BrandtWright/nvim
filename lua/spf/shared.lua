-- The shared theme file: ~/.config/spf/theme.json (under $XDG_CONFIG_HOME when
-- set), which publishes the spf theme for any program, with or without X. It
-- holds the palette ("palette") and the concepts ("concepts"), each colour
-- already resolved to #rrggbb. Missing or unreadable, every lookup returns nil
-- and the caller keeps its baked-in color, so a host without the file (a
-- server, CI) still gets the theme's defaults.
local M = {}

--- Where the theme file is: $XDG_CONFIG_HOME/spf/theme.json, or
--- ~/.config/spf/theme.json.
---@return string
M.path = function()
  local base = vim.env.XDG_CONFIG_HOME
  if base == nil or base == "" then
    base = vim.fn.expand("~/.config")
  end
  return base .. "/spf/theme.json"
end

--- Decodes the file's text. Pure (no IO), so it is unit-testable.
---@param text string
---@return table|nil
M.decode = function(text)
  local ok, data = pcall(vim.json.decode, text)
  if ok and type(data) == "table" then
    return data
  end
end

--- Returns `data.palette.truecolor[group][name]` if it is a #rrggbb hex color,
--- otherwise nil. Pure.
---@param data table|nil
---@param group string e.g. "normal", "bright", "ui"
---@param name string e.g. "red", "cursor_line"
---@return string|nil
M.color = function(data, group, name)
  local palette = type(data) == "table" and data.palette
  local truecolor = type(palette) == "table" and palette.truecolor
  local colors = type(truecolor) == "table" and truecolor[group]
  local value = type(colors) == "table" and colors[name]
  if type(value) == "string" and value:match("^#%x%x%x%x%x%x$") then
    return value
  end
end

-- The file, read once and cached; false once found missing or unreadable.
local cache = nil

--- The theme file's contents, or nil.
---@return table|nil
M.load = function()
  if cache == nil then
    cache = false
    local file = io.open(M.path(), "r")
    if file then
      local text = file:read("*a")
      file:close()
      cache = M.decode(text) or false
    end
  end
  return cache or nil
end

--- Returns the concept `name` from `data.concepts`, keeping only valid parts: fg
--- and bg as #rrggbb, style as a string. nil for a concept the file lacks. Pure.
---@param data table|nil
---@param name string e.g. "error", "selection"
---@return { fg: string?, bg: string?, style: string? }|nil
M.concept_of = function(data, name)
  local concepts = type(data) == "table" and data.concepts
  local concept = type(concepts) == "table" and concepts[name]
  if type(concept) ~= "table" then
    return nil
  end
  local result = {}
  for _, part in ipairs({ "fg", "bg" }) do
    local value = concept[part]
    if type(value) == "string" and value:match("^#%x%x%x%x%x%x$") then
      result[part] = value
    end
  end
  if type(concept.style) == "string" then
    result.style = concept.style
  end
  return result
end

--- A concept from the theme file, or nil.
---@param name string
---@return { fg: string?, bg: string?, style: string? }|nil
M.concept = function(name)
  return M.concept_of(M.load(), name)
end

--- A palette color from the theme file, or nil.
---@param group string
---@param name string
---@return string|nil
M.palette = function(group, name)
  return M.color(M.load(), group, name)
end

return M

-- <C-Space>/<BS> in lua/config/keymaps.lua drive Neovim's private
-- vim.treesitter._select module, so a Neovim upgrade could break them silently.

local function press(keys)
  vim.api.nvim_feedkeys(vim.keycode(keys), "mtx", false)
end

-- The currently selected text.
local function selection()
  local lines = vim.fn.getregion(vim.fn.getpos("v"), vim.fn.getpos("."), { type = vim.fn.mode() })
  return table.concat(lines, "\n")
end

describe("incremental selection", function()
  before_each(function()
    dofile(vim.fn.getcwd() .. "/lua/config/keymaps.lua")
    vim.cmd("enew!")
    vim.api.nvim_buf_set_lines(0, 0, -1, false, { "local x = foo(bar + 1)" })
    vim.bo.filetype = "lua"
    vim.treesitter.start(0, "lua")
    vim.api.nvim_win_set_cursor(0, { 1, 14 }) -- on "bar"
  end)

  after_each(function()
    vim.cmd("normal! \27")
  end)

  local function after(keys)
    local got
    vim.keymap.set({ "n", "x" }, "<F12>", function()
      got = { mode = vim.fn.mode(), text = selection() }
    end)
    press(keys .. "<F12><Esc>")
    vim.keymap.del({ "n", "x" }, "<F12>")
    return got
  end

  it("starts on the node under the cursor", function()
    assert.are.same({ mode = "v", text = "bar" }, after("<C-Space>"))
  end)

  it("expands to the parent node", function()
    assert.are.equal("bar + 1", after("<C-Space><C-Space>").text)
    assert.are.equal("foo(bar + 1)", after("<C-Space><C-Space><C-Space>").text)
  end)

  it("takes a count", function()
    assert.are.equal("bar + 1", after("2<C-Space>").text)
  end)

  it("shrinks back to where it came from", function()
    assert.are.equal("bar", after("<C-Space><C-Space><BS>").text)
  end)
end)

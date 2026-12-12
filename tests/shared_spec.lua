local shared = require("spf.shared")

describe("spf.shared.decode", function()
  it("decodes the theme file's JSON", function()
    local data = shared.decode('{"name": "spf", "palette": {"truecolor": {"normal": {"red": "#c88484"}}}}')
    assert.equals("spf", data.name)
    assert.equals("#c88484", data.palette.truecolor.normal.red)
  end)

  it("returns nil for text that isn't a JSON object", function()
    assert.is_nil(shared.decode("not json"))
    assert.is_nil(shared.decode('"a string"'))
    assert.is_nil(shared.decode(""))
  end)
end)

describe("spf.shared.color", function()
  local data = {
    palette = {
      truecolor = {
        normal = { red = "#c88484", short = "#abc", bad = "#gggggg", number = 174 },
        ui = { cursor_line = "#221c19" },
      },
    },
  }

  it("returns a palette color by group and name", function()
    assert.equals("#c88484", shared.color(data, "normal", "red"))
    assert.equals("#221c19", shared.color(data, "ui", "cursor_line"))
  end)

  it("returns nil for anything but #rrggbb", function()
    assert.is_nil(shared.color(data, "normal", "short"))
    assert.is_nil(shared.color(data, "normal", "bad"))
    assert.is_nil(shared.color(data, "normal", "number"))
  end)

  it("returns nil for a missing group, name or file", function()
    assert.is_nil(shared.color(data, "bright", "red"))
    assert.is_nil(shared.color(data, "normal", "absent"))
    assert.is_nil(shared.color(nil, "normal", "red"))
    assert.is_nil(shared.color({ palette = "nonsense" }, "normal", "red"))
  end)
end)

describe("spf.shared.load", function()
  local orig_env = vim.env.XDG_CONFIG_HOME
  local orig_module = package.loaded["spf.shared"]
  local dir

  before_each(function()
    dir = vim.fn.tempname()
    vim.fn.mkdir(dir .. "/spf", "p")
    vim.env.XDG_CONFIG_HOME = dir
    -- A fresh module, so its cache reflects this test's file.
    package.loaded["spf.shared"] = nil
  end)

  after_each(function()
    vim.env.XDG_CONFIG_HOME = orig_env
    vim.fn.delete(dir, "rf")
    -- Restore the shared module so specs running after this one get the real one.
    package.loaded["spf.shared"] = orig_module
  end)

  it("reads $XDG_CONFIG_HOME/spf/theme.json", function()
    vim.fn.writefile({ '{"palette": {"truecolor": {"normal": {"blue": "#899fd2"}}}}' }, dir .. "/spf/theme.json")
    local fresh = require("spf.shared")
    assert.equals(dir .. "/spf/theme.json", fresh.path())
    assert.equals("#899fd2", fresh.palette("normal", "blue"))
  end)

  it("returns nil (no error) when the file is missing", function()
    local fresh = require("spf.shared")
    assert.is_nil(fresh.load())
    assert.is_nil(fresh.palette("normal", "blue"))
  end)

  it("returns nil (no error) when the file isn't JSON", function()
    vim.fn.writefile({ "not json" }, dir .. "/spf/theme.json")
    local fresh = require("spf.shared")
    assert.is_nil(fresh.palette("normal", "blue"))
  end)
end)

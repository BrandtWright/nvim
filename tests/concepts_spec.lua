local concepts = require("spf.concepts")
local shared = require("spf.shared")

describe("spf.shared.concept_of", function()
  local data = {
    concepts = {
      error = { fg = "#c88484", fg_256 = 174 },
      selection = { bg = "#333333", fg = "nonsense" },
      heading_1 = { fg = "#dea1a1", style = "bold" },
    },
  }

  it("returns a concept's valid parts", function()
    assert.same({ fg = "#c88484" }, shared.concept_of(data, "error"))
    assert.same({ bg = "#333333" }, shared.concept_of(data, "selection"))
    assert.same({ fg = "#dea1a1", style = "bold" }, shared.concept_of(data, "heading_1"))
  end)

  it("returns nil for a concept or file that isn't there", function()
    assert.is_nil(shared.concept_of(data, "absent"))
    assert.is_nil(shared.concept_of(nil, "error"))
    assert.is_nil(shared.concept_of({ concepts = "nonsense" }, "error"))
  end)
end)

describe("spf.concepts.keyset", function()
  it("takes each part from the file over the fallback", function()
    assert.same(
      { fg = "#111111", bg = "#bbbbbb" },
      concepts.keyset({ fg = "#111111" }, { fg = "#aaaaaa", bg = "#bbbbbb" })
    )
  end)

  it("uses the fallback without the file", function()
    assert.same({ fg = "#aaaaaa", bold = true }, concepts.keyset(nil, { fg = "#aaaaaa", style = "bold" }))
  end)

  it("sets every attribute of a style with more than one", function()
    assert.same(
      { fg = "#aaaaaa", bold = true, italic = true },
      concepts.keyset(nil, { fg = "#aaaaaa", style = "bold italic" })
    )
  end)

  it("colors only the line for undercurl", function()
    assert.same({ sp = "#c88484", undercurl = true }, concepts.keyset(nil, { fg = "#c88484", style = "undercurl" }))
  end)
end)

describe("spf.concepts.get", function()
  it("returns every concept spf uses", function()
    for name in pairs(concepts.fallbacks) do
      assert.is_table(concepts.get(name), name)
    end
  end)

  it("errors on a concept spf doesn't have", function()
    assert.has_error(function()
      concepts.get("no_such_concept")
    end)
  end)

  it("sets the groups it maps on the groups themselves", function()
    local links = require("spf").build().links
    assert.same(concepts.get("error"), links.DiagnosticError)
    assert.same(concepts.get("selection"), links.Visual)
    assert.same(concepts.get("document"), links.Normal)
  end)
end)

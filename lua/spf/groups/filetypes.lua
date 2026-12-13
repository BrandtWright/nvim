-- Filetype-specific groups (vimdoc, markdown, terraform).
-- c(concept): a theme concept's colors (spf/concepts), set on the group itself.
local c = require("spf.concepts").get

return {
  -- Vimdoc
  ["@label.vimdoc"] = "Function",

  -- markdown: headings on bands, body text (the theme's heading concepts);
  -- markers (bullets, numbers, a quote's bar, rules) dim; code on the panel
  markdownH1 = c("heading_1"),
  markdownH2 = c("heading_2"),
  markdownH3 = c("heading_3"),
  markdownH4 = c("heading_4"),
  markdownH5 = c("heading_5"),
  markdownH6 = c("heading_6"),
  ["@markup.heading.1.markdown"] = "markdownH1",
  ["@markup.heading.2.markdown"] = "markdownH2",
  ["@markup.heading.3.markdown"] = "markdownH3",
  ["@markup.heading.4.markdown"] = "markdownH4",
  ["@markup.heading.5.markdown"] = "markdownH5",
  ["@markup.heading.6.markdown"] = "markdownH6",
  markdownCode = c("code"),
  markdownCodeBlock = "markdownCode",
  markdownCodeDelimiter = {},
  markdownBlockquote = c("markup"),
  markdownListMarker = c("markup"),
  markdownOrderedListMarker = "markdownListMarker",
  markdownRule = "markdownBlockquote",
  markdownHeadingRule = {},
  markdownUrlDelimiter = {},
  markdownLinkDelimiter = {},
  markdownLinkTextDelimiter = {},
  markdownHeadingDelimiter = {},
  markdownUrl = {},
  markdownUrlTitleDelimiter = {},
  markdownLinkText = {},
  markdownIdDeclaration = {},
  ["@punctuation.special.markdown"] = "markdownBlockquote",

  -- Terraform
  ["@lsp.type.type.terraform"] = "Keyword",
}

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
}

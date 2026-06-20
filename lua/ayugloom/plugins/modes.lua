local c = require('ayugloom.colors')
local base = require('ayugloom.base')
local lush = require('lush')

return lush(
  function()
    return {
      -- Mode colors
      ModesCopy({ bg = c.light_blue }),
      ModesDelete({ bg = c.red }),
      ModesInsert({ base.CursorInsert }),
      ModesVisual({ base.CursorVisual }),
      ModesDefault({ bg = c.fg }),

      -- Copy mode cursor line
      ModesCopyCursorLine({ bg = c.light_blue.darken(30) }),
      ModesCopyCursorLineNr({ fg = c.light_blue, bg = c.light_blue.darken(30) }),
      ModesCopyCursorLineSign({ bg = c.light_blue.darken(30) }),
      ModesCopyCursorLineFold({ bg = c.light_blue.darken(30) }),

      -- Delete mode cursor line
      ModesDeleteCursorLine({ bg = c.red.darken(30) }),
      ModesDeleteCursorLineNr({ fg = c.red, bg = c.red.darken(30) }),
      ModesDeleteCursorLineSign({ bg = c.red.darken(30) }),
      ModesDeleteCursorLineFold({ bg = c.red.darken(30) }),

      -- Insert mode cursor line
      ModesInsertCursorLine({ base.CursorLine }),
      ModesInsertCursorLineNr({ fg = base.CursorInsert.bg, bg = base.CursorLine.bg }),
      ModesInsertCursorLineSign({ base.CursorLineSign }),
      ModesInsertCursorLineFold({ base.CursorLineFold }),

      -- Visual mode cursor line
      ModesVisualCursorLine({ base.CursorLine }),
      ModesVisualCursorLineNr({ fg = base.CursorVisual.bg, bg = base.CursorLine.bg }),

      -- Mode messages
      ModesDefaultModeMsg({ base.ModeMsg }),
      ModesInsertModeMsg({ fg = base.CursorInsert.bg, bold = true }),
      ModesVisualModeMsg({ fg = base.CursorVisual.bg, bold = true }),

      -- Visual selection
      ModesVisualVisual({ base.Visual }),
    }
  end
)

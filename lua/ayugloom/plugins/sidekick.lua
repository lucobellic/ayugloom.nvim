local base = require('ayugloom.base')
local c = require('ayugloom.colors')
local lush = require('lush')

return lush(
  function()
    return {
      SidekickDiffContext({ bg = 'NONE', fg = 'NONE', italic = true }),
      SidekickDiffDelete({ bg = base.DiffDelete.bg, strikethrough = true }),
      SidekickDiffAdd({ fg = c.syntax.comment, italic = true }),
      SidekickDiffChange({ base.DiffChange }),
      SidekickSign({ fg = c.green }),
    }
  end
)

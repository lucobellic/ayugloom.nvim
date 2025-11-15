local base = require('ayugloom.base')
local c = require('ayugloom.colors')
local lush = require('lush')

return lush(
  function()
    return {
      SidekickDiffContext({ bg = 'NONE', fg = 'NONE', italic = true }),
      SidekickDiffDelete({ base.DiffDelete }),
      SidekickDiffAdd({ base.DiffAdd }),
      SidekickDiffChange({ base.DiffChange }),
      SidekickSign({ fg = c.green }),
    }
  end
)

local base = require('ayugloom.base')
local c = require('ayugloom.colors')
local lush = require('lush')

return lush(
  function()
    return {
      CopilotNesInline({ base.ComplHint }),
      CopilotNesDiffContext({ italic = true }),
      CopilotNesDiffDelete({ bg = base.DiffDelete.bg, strikethrough = true }),
      CopilotNesDiffAdd({ bg = base.DiffAdd.bg, italic = true }),
      CopilotNesDiffChange({ base.DiffChange }),
      CopilotNesSign({ fg = c.green }),
    }
  end
)

local base = require('ayugloom.base')
local c = require('ayugloom.colors')
local lush = require('lush')

return lush(
  function()
    return {
      GitGutterAdd({ fg = c.syntax.string }),
      GitGutterChange({ fg = c.syntax.tag }),
      GitGutterDelete({ fg = c.syntax.markup }),
      GitGutterChangeDelete({ fg = c.syntax.func }),

      GitSignsAddPreview({ GitGutterAdd }),
      GitSignsDeletePreview({ GitGutterDelete }),
      GitSignsChangePreview({ GitGutterChange }),
    }
  end
)

local base = require('ayugloom.base')
local lush = require('lush')

return lush(
  function()
    return {
      FlashLabel({ fg = base.Substitute.bg }),
      FlashMatch({ fg = base.Search.bg }),
    }
  end
)

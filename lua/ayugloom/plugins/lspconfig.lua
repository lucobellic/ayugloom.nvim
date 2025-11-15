local base = require('ayugloom.base')
local lush = require('lush')

return lush(function()
  return {
    LspInfoBorder({ base.FloatBorder }),
  }
end)

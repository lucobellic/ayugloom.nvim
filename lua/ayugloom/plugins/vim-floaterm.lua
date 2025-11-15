local base = require('ayugloom.base')
local lush = require('lush')

return lush(function()
  return {
    FloatermBorder({ base.FloatBorder }),
    Floaterm({ base.NormalFloat }),
  }
end)

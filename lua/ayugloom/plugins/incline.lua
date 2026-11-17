local c = require('ayugloom.colors')
local lush = require('lush')

return lush(function()
  return {
    InclineUnfocused({ fg = c.guide }),
  }
end)

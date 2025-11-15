local base = require('ayugloom.base')
local c = require('ayugloom.colors')
local lush = require('lush')

return lush(function()
  return {
    semshiImported({ fg = c.syntax.namespace }),
    -- semshiGlobal { fg = base.PreProc.fg },
    -- semshiSemiGlobal{ fg = base.Normal.fg },
  }
end)

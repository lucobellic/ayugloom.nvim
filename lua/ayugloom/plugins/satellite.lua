local base = require('ayugloom.base')
local c = require('ayugloom.colors')
local lush = require('lush')

return lush(
  function()
    return {
      SatelliteMark({ base.NonText }),
      SatelliteBar({ bg = base.Visual.bg }),
      SatelliteCursor({ fg = c.magenta }),
      SatelliteSearchCurrent({ fg = c.light_red }),
    }
  end
)

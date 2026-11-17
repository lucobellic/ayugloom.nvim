local base = require('ayugloom.base')
local c = require('ayugloom.colors')
local lush = require('lush')

return lush(
  function()
    return {
      SnacksDashboardTitle({ base.Normal }),
      SnacksDashboardHeader({ base.Normal }),
      SnacksDashboardFooter({ base.Normal }),
      -- Snacks links these to NonText, which is too dim for readable text
      SnacksDashboardDir({ fg = c.guide }),
      SnacksPickerDir({ fg = c.guide }),
      SnacksPickerTotals({ fg = c.guide }),
    }
  end
)

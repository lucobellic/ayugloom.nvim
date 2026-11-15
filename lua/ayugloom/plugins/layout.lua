local base = require('ayugloom.base')
local lush = require('lush')

return lush(
  function()
    return {
      LayoutActive({ base.Identifier }),
      LayoutHover({ base.Normal }),
      LayoutInactive({ base.Directory }),
      LayoutPickActive({ base.diffAdded }),
      LayoutPickInactive({ base.diffAdded }),
      LayoutSeparatorActive({ base.StatusLine }),
      LayoutSeparatorInactive({ base.StatusLine }),
    }
  end
)

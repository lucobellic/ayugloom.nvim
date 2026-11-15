local base = require('ayugloom.base')
local lush = require('lush')

return lush(
  function()
    return {
      DiffviewDiffDelete({ base.DiffDelete }),
      DiffviewDiffDeleteDim({ base.DiffDelete }),
      DiffviewDiffAddAsDelete({ base.DiffDelete }),
      DiffviewFolderSign({ base.Directory }),
    }
  end
)

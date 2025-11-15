local base = require('ayugloom.base')
local lush = require('lush')

return lush(
  function()
    return {
      DiffviewDiffDelete({ base.Comment }),
      DiffviewDiffAddAsDelete({ base.DiffDelete }),
      DiffviewFolderSign({ base.Directory }),
    }
  end
)

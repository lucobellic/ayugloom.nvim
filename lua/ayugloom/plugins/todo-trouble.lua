local base = require('ayugloom.base')
local c = require('ayugloom.colors')
local lush = require('lush')

return lush(
  function()
    return {
      TodoTroubleError({ base.DiagnosticError }),
      TodoTroubleWarn({ base.DiagnosticWarn }),
      TodoTroubleInfo({ base.DiagnosticInfo }),
      TodoTroubleHint({ base.DiagnosticHint }),
      TodoTroubleDefault({ base.DiagnosticHint }),
      TodoTroubleTest({ base.DiagnosticHint }),
    }
  end
)

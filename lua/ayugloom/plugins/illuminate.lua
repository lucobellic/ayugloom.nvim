local color = require('ayugloom.colors')
local lush = require('lush')

return lush(
  function()
    return {
      IlluminatedWordText({ bg = color.match }),
      IlluminatedWordRead({ bg = color.match }),
      IlluminatedWordWrite({ bg = color.match }),
    }
  end
)

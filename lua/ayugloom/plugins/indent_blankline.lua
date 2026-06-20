local colors = require('ayugloom.colors')
local lush = require('lush')

return lush(function()
  return {
    IndentBlankLineChar({ fg = colors.dark_grey }),
  }
end)

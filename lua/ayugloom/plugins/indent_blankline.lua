local lush = require('lush')

return lush(function()
  return {
    IndentBlankLineChar({ fg = lush.hsl('#273747') }),
  }
end)

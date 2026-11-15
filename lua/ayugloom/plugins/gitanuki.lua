local color = require('ayugloom.colors')
local lush = require('lush')

return lush(function()
  return {
    GitanukiReviewBorder({ fg = color.magenta }),
  }
end)

local lush = require('lush')

return lush(
  function()
    return {
      MiniSnippetsCurrent({ underdashed = true }),
      MiniSnippetsCurrentReplace({ underdashed = true }),
      MiniSnippetsFinal({ underdashed = true }),
      MiniSnippetsUnvisited({ underdashed = true }),
      MiniSnippetsVisited({ underdashed = true }),
    }
  end
)

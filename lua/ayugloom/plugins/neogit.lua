local base = require('ayugloom.base')
local lush = require('lush')

return lush(
  function()
    return {
      NeogitDiffHeader({ base.Title }),
      NeogitDiffHeaderHighlight({ NeogitDiffHeader }),
      NeogitDiffDelete({ base.diffRemoved }),
      NeogitDiffDeleteHighlight({ NeogitDiffDelete }),
      NeogitDiffAdd({ base.diffAdded }),
      NeogitDiffAddCursor({ NeogitDiffAdd }),
      NeogitDiffAddHighlight({ NeogitDiffAdd }),
      NeogitCommitViewHeader({ base.Title }),
      NeogitHunkHeader({ base.Title }),
      NeogitHunkHeaderHighlight({ NeogitHunkHeader }),
      NeogitHunkMergeHeader({ base.Title }),
      NeogitHunkMergeHeaderCursor({ NeogitHunkMergeHeader }),
      NeogitHunkMergeHeaderHighlight({ NeogitHunkMergeHeader }),
      NeogitHunkHeaderCursor({ base.Title }),
      NeogitHunkHeaderCursorHighlight({ NeogitHunkHeaderCursor }),
      NeogitDiffContext({ base.Comment }),
      NeogitDiffContextCursor({ NeogitDiffContext }),
      NeogitDiffContextHighlight({ NeogitDiffContextCursor }),
    }
  end
)

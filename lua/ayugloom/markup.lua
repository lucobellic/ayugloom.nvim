local base = require('ayugloom.base')
local colors = require('ayugloom.colors')
local lush = require('lush')

local darken = 90

local gradient = {
  colors.light_blue,
  colors.light_green,
  colors.light_orange,
  colors.light_red,
  colors.magenta,
  colors.light_yellow,
  colors.cyan,
}

return lush(function(injected_functions)
  local sym = injected_functions.sym
  return {
    sym('@markup')({ base.Special }),
    -- sym '@markup.raw.block.markdown'        { base.Comment, italic = true },
    sym('@markup.heading.1.markdown')({ fg = gradient[1] }),
    sym('@markup.heading.1.marker.markdown')({ fg = gradient[1], italic = true }),
    RenderMarkdownH1Bg({ bg = gradient[1].darken(darken) }),
    sym('@markup.heading.2.markdown')({ fg = gradient[2] }),
    sym('@markup.heading.2.marker.markdown')({ fg = gradient[2], italic = true }),
    RenderMarkdownH2Bg({ bg = gradient[2].darken(darken) }),
    sym('@markup.heading.3.markdown')({ fg = gradient[3] }),
    sym('@markup.heading.3.marker.markdown')({ fg = gradient[3], italic = true }),
    RenderMarkdownH3Bg({ bg = gradient[3].darken(darken) }),
    sym('@markup.heading.4.markdown')({ fg = gradient[4] }),
    sym('@markup.heading.4.marker.markdown')({ fg = gradient[4], italic = true }),
    RenderMarkdownH4Bg({ bg = gradient[4].darken(darken) }),
    sym('@markup.heading.5.markdown')({ fg = gradient[5] }),
    sym('@markup.heading.5.marker.markdown')({ fg = gradient[5], italic = true }),
    RenderMarkdownH5Bg({ bg = gradient[5].darken(darken) }),
    sym('@markup.heading.6.markdown')({ fg = gradient[6] }),
    sym('@markup.heading.6.marker.markdown')({ fg = gradient[6], italic = true }),
    RenderMarkdownH6Bg({ bg = gradient[6].darken(darken) }),
    sym('@markup.heading.7.markdown')({ fg = gradient[7] }),
    sym('@markup.heading.7.marker.markdown')({ fg = gradient[7], italic = true }),
    RenderMarkdownH7Bg({ bg = gradient[7].darken(darken) }),
  }
end)

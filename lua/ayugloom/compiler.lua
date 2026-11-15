local M = {}

M.path = vim.fn.stdpath('cache') .. '/ayugloom'

local fmt = string.format

-- Serialize a table of nvim_set_hl attributes to a valid Lua table literal.
-- Mirrors catppuccin's approach: custom serializer instead of vim.inspect
-- to produce compact, unambiguous output.
local function inspect(t)
  local list = {}
  for k, v in pairs(t) do
    local tv = type(v)
    if tv == 'string' then
      table.insert(list, fmt('%s = "%s"', k, v))
    elseif tv == 'table' then
      table.insert(list, fmt('%s = %s', k, inspect(v)))
    else
      table.insert(list, fmt('%s = %s', k, tostring(v)))
    end
  end
  return fmt('{ %s }', table.concat(list, ', '))
end

--- Compile the ayugloom lush spec into a Lua bytecode cache file.
-- Uses lush.compile() to resolve all highlight groups, then wraps every
-- nvim_set_hl call in a function that is dumped to bytecode with
-- string.dump() — same technique used by catppuccin/nvim.
function M.compile()
  -- Flush module cache so a recompile always picks up the latest source.
  for name in pairs(package.loaded) do
    if name:match('^ayugloom') then
      package.loaded[name] = nil
    end
  end

  local lush = require('lush')
  -- lush.compile() is the public API: parses the spec and returns a flat
  -- table of { [group_name] = { fg = ..., bg = ..., link = ..., ... } }.
  local compiled = lush.compile(require('ayugloom'))

  -- Build a Lua source string whose top-level expression is:
  --   return string.dump(function() ... end, true)
  -- Executing this string returns the bytecode of the inner function.
  -- The `true` argument to string.dump strips debug info for a smaller file.
  local lines = {
    [[return string.dump(function()
vim.o.termguicolors = true
if vim.g.colors_name then vim.cmd("hi clear") end
vim.o.background = "dark"
vim.g.colors_name = "ayugloom"
local h = vim.api.nvim_set_hl]],
  }

  for group, attrs in pairs(compiled) do
    table.insert(lines, fmt('h(0, "%s", %s)', group, inspect(attrs)))
  end

  table.insert(lines, 'end, true)')

  -- Evaluate the source string to obtain the bytecode blob.
  local source = table.concat(lines, '\n')
  local chunk, err = load(source, '=ayugloom_build')
  if not chunk then
    vim.notify(fmt('ayugloom: compile error: %s', err), vim.log.levels.ERROR)
    return false
  end

  if vim.fn.isdirectory(M.path) == 0 then
    vim.fn.mkdir(M.path, 'p')
  end

  local file = io.open(M.path .. '/compiled', 'wb')
  if not file then
    vim.notify(fmt('ayugloom: cannot write cache to %s', M.path), vim.log.levels.ERROR)
    return false
  end
  file:write(chunk()) -- chunk() executes the string.dump(...) call and returns bytecode
  file:close()

  vim.notify('ayugloom: compiled successfully', vim.log.levels.INFO)
  return true
end

--- Load the compiled bytecode cache, compiling on-demand if absent.
function M.load()
  local f = loadfile(M.path .. '/compiled')
  if not f then
    if not M.compile() then
      -- Compilation failed — fall back to the lush runtime path.
      require('lush')(require('ayugloom'))
      return
    end
    f = loadfile(M.path .. '/compiled')
  end
  f()
end

return M

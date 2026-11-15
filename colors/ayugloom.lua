-- Fast path: load pre-compiled bytecode cache via ayugloom.compiler.
-- First run or after theme changes: run :AyugloomCompile to rebuild the cache.
-- For live editing with :Lushify, open lua/ayugloom/init.lua directly.
require('ayugloom.compiler').load()

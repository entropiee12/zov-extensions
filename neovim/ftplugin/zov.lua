-- Zov Neovim integration. License: BSD-2-Clause (see the repository LICENSE).

vim.bo.commentstring = '// %s'
vim.bo.comments = '://'

local started_treesitter = false
pcall(function()
  local zov = require('zov')
  if zov.parser_available() then
    started_treesitter = pcall(vim.treesitter.start, 0, 'zov')
  end
end)

-- Keep the legacy regex syntax as a fallback for runtimes without the parser.
if not started_treesitter then
  vim.bo.syntax = 'zov'
end
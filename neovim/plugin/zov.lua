-- Zov Neovim integration. License: BSD-2-Clause (see the repository LICENSE).

local group = vim.api.nvim_create_augroup('zov_filetype', { clear = true })
vim.api.nvim_create_autocmd({ 'BufReadPost', 'BufNewFile' }, {
  group = group,
  pattern = { '*.zov' },
  command = 'setfiletype zov',
})

local function command(name, impl, description)
  vim.api.nvim_create_user_command(name, impl, {
    desc = description,
    force = true,
  })
end

command('ZovLspStart', function()
  require('zov').start()
end, 'Start the Zov language server for the current buffer')

command('ZovLspStop', function()
  require('zov').stop()
end, 'Stop Zov language servers for the current buffer')

command('ZovLspRestart', function()
  require('zov').restart()
end, 'Restart the Zov language server for the current buffer')

command('ZovLspInfo', function()
  vim.notify(require('zov').info(), vim.log.levels.INFO)
end, 'Report the Zov language server state for the current buffer')

command('ZovHealth', function()
  require('zov').health()
end, 'Check the Zov Neovim installation')
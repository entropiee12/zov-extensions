-- Zov Neovim integration. License: BSD-2-Clause (see the repository LICENSE).

local M = {}

---@class ZovConfig
---@field enable boolean Start the language server from ZovLspStart and FileType.
---@field cmd string[]|string Command used to start `zov-lsp`.
---@field filetypes string[] Filetypes that should attach the language server.
---@field root_markers string[] Project markers used to locate the language server root.
---@field root_dir nil|string|fun(bufnr: integer): string? Explicit root override.
---@field init_options table? Initialization options forwarded to `zov-lsp`.
---@field on_attach fun(client: table, bufnr: integer)? Called after the language client attaches.
---@field capabilities table? Client capabilities forwarded to `zov-lsp`.

---@type ZovConfig
M.defaults = {
  enable = true,
  cmd = { 'zov-lsp' },
  filetypes = { 'zov' },
  root_markers = { 'zov.toml', '.git' },
  root_dir = nil,
  init_options = nil,
  on_attach = nil,
  capabilities = nil,
}

M.version = '1.0.0'

M.config = M.defaults

local group = vim.api.nvim_create_augroup('zov_lsp', { clear = true })
local autocmd_created = false
local binary_warning_sent = false

local function is_nvim_011()
  return vim.fn.has('nvim-0.11') == 1
end

local function command_exists(command)
  if type(command) == 'string' and command:sub(1, 1) == '/' then
    return vim.fn.filereadable(command) == 1
  end

  return vim.fn.executable(command) == 1
end

local function root_dir(bufnr)
  if type(M.config.root_dir) == 'function' then
    return M.config.root_dir(bufnr)
  end

  if type(M.config.root_dir) == 'string' then
    return M.config.root_dir
  end

  if vim.fs and vim.fs.root then
    local root = vim.fs.root(bufnr, M.config.root_markers)
    if root then
      return root
    end
  end

  return vim.fn.getcwd()
end

local function get_clients(bufnr)
  if vim.lsp and vim.lsp.get_clients then
    return vim.lsp.get_clients({ bufnr = bufnr })
  end

  return vim.lsp.get_active_clients({ bufnr = bufnr })
end

local function client_config(bufnr)
  local config = {
    name = 'zov-lsp',
    cmd = M.config.cmd,
    filetypes = M.config.filetypes,
    root_dir = root_dir(bufnr),
    init_options = M.config.init_options,
    capabilities = M.config.capabilities,
  }

  local user_on_attach = M.config.on_attach
  config.on_attach = function(client, attached_bufnr)
    if user_on_attach then
      user_on_attach(client, attached_bufnr)
    end
  end

  return config
end

local function start_client(bufnr, config)
  if is_nvim_011() then
    return vim.lsp.start(config, { bufnr = bufnr })
  end

  config.bufnr = bufnr
  local start_fn = vim.lsp.start_client or vim.lsp.start
  return start_fn(config)
end

local function warn_missing_binary(command)
  if binary_warning_sent then
    return
  end

  binary_warning_sent = true
  vim.schedule(function()
    vim.notify(
      string.format(
        'zov.nvim: zov-lsp was not found as "%s". Install zov-lsp or set cmd in require("zov").setup().',
        tostring(command)
      ),
      vim.log.levels.WARN
    )
  end)
end

---Report whether the Tree-sitter `zov` parser is registered with Neovim.
---@return boolean
function M.parser_available()
  if not vim.treesitter or not vim.treesitter.language then
    return false
  end

  if not pcall(vim.treesitter.language.add, 'zov') then
    return false
  end

  -- `language.add` can register the name without a runtime parser being
  -- loadable, so also require the language to inspect successfully.
  return pcall(vim.treesitter.language.inspect, 'zov')
end

parser_available = M.parser_available

---Attach the Zov language server to a buffer.
---@param bufnr integer? Buffer number; defaults to the current buffer.
function M.start(bufnr)
  bufnr = bufnr or 0
  if bufnr == 0 then
    bufnr = vim.api.nvim_get_current_buf()
  end

  if not M.config.enable then
    return
  end

  if #get_clients(bufnr) > 0 then
    return
  end

  local command = type(M.config.cmd) == 'table' and M.config.cmd[1] or M.config.cmd
  if not command_exists(command) then
    warn_missing_binary(command)
    return
  end

  local config = client_config(bufnr)
  local ok, result = pcall(start_client, bufnr, config)
  if not ok then
    vim.schedule(function()
      vim.notify('zov.nvim: could not start zov-lsp: ' .. tostring(result), vim.log.levels.ERROR)
    end)
    return
  end

  return result
end

---Stop Zov language servers attached to a buffer.
---@param bufnr integer? Buffer number; defaults to the current buffer.
function M.stop(bufnr)
  bufnr = bufnr or 0
  if bufnr == 0 then
    bufnr = vim.api.nvim_get_current_buf()
  end

  for _, client in ipairs(get_clients(bufnr)) do
    pcall(function()
      client.stop()
    end)
  end
end

---Restart the Zov language server for a buffer.
---@param bufnr integer? Buffer number; defaults to the current buffer.
function M.restart(bufnr)
  M.stop(bufnr)
  vim.schedule(function()
    M.start(bufnr)
  end)
end

---Report the language server state for a buffer.
---@param bufnr integer? Buffer number; defaults to the current buffer.
function M.info(bufnr)
  bufnr = bufnr or 0
  if bufnr == 0 then
    bufnr = vim.api.nvim_get_current_buf()
  end

  local clients = get_clients(bufnr)
  local status = #clients == 0 and 'not running' or 'running'
  local lines = { string.format('zov.nvim %s — zov-lsp: %s', M.version, status) }
  for _, client in ipairs(clients) do
    local configured_root = client.config and client.config.root_dir
    table.insert(
      lines,
      string.format('id=%s root=%s', tostring(client.id), tostring(configured_root))
    )
  end

  return table.concat(lines, '\n')
end

---Report the current configuration through ZovLspInfo.
---@return ZovConfig
function M.get_config()
  return M.config
end

---Diagnose the Zov Neovim installation for `:checkhealth zov`.
function M.health()
  vim.health.start('Zov')

  if M.config.enable then
    vim.health.info('Language server startup is enabled.')
  else
    vim.health.info('Language server startup is disabled by require("zov").setup({ enable = false }).')
  end

  local command = type(M.config.cmd) == 'table' and M.config.cmd[1] or M.config.cmd
  if command_exists(command) then
    vim.health.ok(string.format('Found zov-lsp executable: %s.', tostring(command)))
  else
    vim.health.warn(
      string.format('Could not find zov-lsp executable: %s.', tostring(command))
    )
  end

  if command_exists('zov') then
    vim.health.ok('Found the zov compiler on PATH.')
  else
    vim.health.warn('Could not find the zov compiler on PATH; zov-lsp uses it for diagnostics.')
  end

  local query_files = vim.api.nvim_get_runtime_file('queries/zov/highlights.scm', false)
  if #query_files > 0 then
    vim.health.ok(string.format('Tree-sitter queries are installed: %s', query_files[1]))
  else
    vim.health.warn('Tree-sitter queries were not found on runtimepath.')
  end

vim.health.info('Tree-sitter queries are bundled with zov.nvim; build the parser with the README instructions if no runtime parser is installed.')

  if parser_available() then
    vim.health.ok('A Tree-sitter parser for Zov is available.')
  else
    vim.health.warn(
      'No Tree-sitter parser for Zov is installed. The legacy syntax file still works; see neovim/README.md.'
    )
  end
end

---Configure the Zov Neovim integration.
---@param options ZovConfig? User configuration overrides.
---@return ZovConfig
function M.setup(options)
  M.config = vim.tbl_deep_extend('force', M.defaults, options or {})

  if not M.config.enable then
    if autocmd_created then
      vim.api.nvim_del_augroup_by_name(group)
      autocmd_created = false
    end
    return M.config
  end

  if not autocmd_created then
    autocmd_created = true
    vim.api.nvim_create_autocmd('FileType', {
      group = group,
      pattern = M.config.filetypes,
      callback = function(args)
        M.start(args.buf)
      end,
    })
  end

  if vim.api.nvim_get_current_buf() and vim.bo.filetype == 'zov' then
    M.start(vim.api.nvim_get_current_buf())
  end

  return M.config
end

M.setup()

return M
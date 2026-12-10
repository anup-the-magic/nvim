local M = {}

function M.cleanup()
  local uninstalled = vim
    .iter(vim.pack.get())
    :filter(function(x) return not x.active end)
    :map(function(x) return x.spec.name end)
    :totable()
  vim.pack.del(uninstalled)
end

function M.git(repo) return 'https://github.com/' .. x end

return M

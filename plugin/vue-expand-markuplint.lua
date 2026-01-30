-- Prevent double-loading
if vim.g.loaded_vue_expand_markuplint then
  return
end
vim.g.loaded_vue_expand_markuplint = true

-- Create user command for manual setup
vim.api.nvim_create_user_command('VueExpandMarkuplintSetup', function()
  require('vue-expand-markuplint').setup()
end, { desc = 'Setup vue-expand-markuplint LSP' })

-- Create user command for health check
vim.api.nvim_create_user_command('VueExpandMarkuplintHealth', function()
  vim.cmd('checkhealth vue-expand-markuplint')
end, { desc = 'Run vue-expand-markuplint health check' })

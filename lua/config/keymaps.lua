-- Keymaps
-- Clear highlights on search when pressing <Esc> in normal mode
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- V-block selection (WSL doesn't like <C-v>)
vim.keymap.set('n', '<M-v>', '<C-v>', { silent = true, desc = 'Start V-block selection' })

-- Open terminal with Ctrl+`
vim.keymap.set('n', '<leader>t', ':terminal<CR>i', { silent = true, desc = 'Opens terminal in current window' })

-- ============================================================================
-- Line/block movement
-- ============================================================================

-- Move lines up/down with Alt+Up/Down or Alt+j/k
vim.keymap.set('n', '<M-Down>', ':m .+1<CR>==', { silent = true, desc = 'Move line down' })
vim.keymap.set('n', '<M-j>', ':m .+1<CR>==', { silent = true, desc = 'Move line down' })
vim.keymap.set('n', '<M-Up>', ':m .-2<CR>==', { silent = true, desc = 'Move line up' })
vim.keymap.set('n', '<M-k>', ':m .-2<CR>==', { silent = true, desc = 'Move line up' })

vim.keymap.set('i', '<M-Down>', '<Esc>:m .+1<CR>==gi', { silent = true, desc = 'Move line down' })
vim.keymap.set('i', '<M-j>', '<Esc>:m .+1<CR>==gi', { silent = true, desc = 'Move line down' })
vim.keymap.set('i', '<M-Up>', '<Esc>:m .-2<CR>==gi', { silent = true, desc = 'Move line up' })
vim.keymap.set('i', '<M-k>', '<Esc>:m .-2<CR>==gi', { silent = true, desc = 'Move line up' })

vim.keymap.set('v', '<M-Down>', ":m '>+1<CR>gv=gv", { silent = true, desc = 'Move selection down' })
vim.keymap.set('v', '<M-j>', ":m '>+1<CR>gv=gv", { silent = true, desc = 'Move selection down' })
vim.keymap.set('v', '<M-Up>', ":m '<-2<CR>gv=gv", { silent = true, desc = 'Move selection up' })
vim.keymap.set('v', '<M-k>', ":m '<-2<CR>gv=gv", { silent = true, desc = 'Move selection up' })

-- ============================================================================
-- Word-wise navigation and editing
-- ============================================================================

-- Word-wise navigation
vim.keymap.set({ 'n', 'v' }, '<M-Left>', 'b', { silent = true, desc = 'Word left' })
vim.keymap.set({ 'n', 'v' }, '<M-Right>', 'w', { silent = true, desc = 'Word right' })
vim.keymap.set('i', '<M-Left>', '<C-o>b', { silent = true, desc = 'Word left' })
vim.keymap.set('i', '<M-Right>', '<C-o>w', { silent = true, desc = 'Word right' })

-- ============================================================================
-- Black hole register for delete/change (don't clobber clipboard)
-- ============================================================================
vim.keymap.set({ 'n', 'v' }, 'c', '"_c', { silent = true })
vim.keymap.set({ 'n', 'v' }, 'C', '"_C', { silent = true })
vim.keymap.set({ 'n', 'v' }, 'x', '"_x', { silent = true })
vim.keymap.set({ 'n', 'v' }, 'X', '"_X', { silent = true })
vim.keymap.set({ 'n', 'v' }, 's', '"_s', { silent = true })
vim.keymap.set({ 'n', 'v' }, 'S', '"_S', { silent = true })
vim.keymap.set({ 'n', 'v' }, '<Del>', '"_x', { silent = true })

-- Word-wise delete
vim.keymap.set('n', '<M-Del>', '"_dw', { silent = true, desc = 'Delete next word' })
vim.keymap.set('n', '<M-BS>', '"_db', { silent = true, desc = 'Delete previous word' })
vim.keymap.set('i', '<M-Del>', '<C-o>"_dw', { silent = true, desc = 'Delete next word' })
vim.keymap.set('i', '<M-BS>', '<C-o>"_db', { silent = true, desc = 'Delete previous word' })

-- ============================================================================
-- :bd / :bdelete keep the last editor window (see utils.delete_buffer)
-- ============================================================================
vim.api.nvim_create_user_command('Bdelete', function(opts)
  local bufnr = opts.args == '' and vim.api.nvim_get_current_buf() or vim.fn.bufnr(tonumber(opts.args) or opts.args)
  if bufnr < 1 then
    vim.notify('E94: No matching buffer for ' .. opts.args, vim.log.levels.ERROR)
    return
  end
  local ok, err = pcall(require('custom.utils').delete_buffer, bufnr, opts.bang)
  if not ok then
    vim.notify(tostring(err), vim.log.levels.ERROR)
  end
end, { bang = true, nargs = '?', complete = 'buffer', desc = 'Delete buffer, keeping the window' })

for _, name in ipairs({ 'bd', 'bdelete' }) do
  vim.cmd(string.format(
    "cnoreabbrev <expr> %s (getcmdtype() ==# ':' && getcmdline() ==# '%s') ? 'Bdelete' : '%s'", name, name, name))
end

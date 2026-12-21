-- Autocommands

-- Force spaces for all filetypes, overriding ftplugins that set noexpandtab (e.g. Go)
vim.api.nvim_create_autocmd('FileType', {
  pattern = '*',
  callback = function()
    vim.bo.expandtab = true
  end,
})

-- Highlight when yanking (copying) text
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

-- Never split the Neo-tree sidebar: a split made from it (<C-w>v, :split, ...)
-- would only clone the tree into a narrow window. Redo it in the last editor
-- window instead, so the new window duplicates the file being edited.
do
  local utils = require('custom.utils')
  local group = vim.api.nvim_create_augroup('no-neotree-split', { clear = true })

  local function is_neotree(win)
    return vim.bo[vim.api.nvim_win_get_buf(win)].filetype == 'neo-tree'
  end

  -- Remember the last editor window of each tabpage.
  vim.api.nvim_create_autocmd('WinEnter', {
    group = group,
    callback = function()
      local win = vim.api.nvim_get_current_win()
      if utils.is_real_window(win) then
        vim.t.last_editor_win = win
      end
    end,
  })

  -- 'row' if winid sits in a vertical split, 'col' if in a horizontal one.
  local function split_kind(winid)
    local function find(node, parent)
      if node[1] == 'leaf' then
        return node[2] == winid and parent or nil
      end
      for _, child in ipairs(node[2]) do
        local kind = find(child, node[1])
        if kind then return kind end
      end
    end
    return find(vim.fn.winlayout())
  end

  vim.api.nvim_create_autocmd('WinNew', {
    group = group,
    callback = function()
      local new_win = vim.api.nvim_get_current_win()
      if vim.api.nvim_win_get_config(new_win).relative ~= '' or not is_neotree(new_win) then
        return
      end
      -- Let the command that split finish (neo-tree may load a file into it).
      vim.schedule(function()
        if not vim.api.nvim_win_is_valid(new_win) or not is_neotree(new_win)
            or vim.api.nvim_get_current_tabpage() ~= vim.api.nvim_win_get_tabpage(new_win) then
          return
        end
        -- The sidebar it was split from shows the same tree buffer.
        local tree_buf = vim.api.nvim_win_get_buf(new_win)
        local tree_win
        for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
          if win ~= new_win and vim.api.nvim_win_get_buf(win) == tree_buf then
            tree_win = win
            break
          end
        end
        if not tree_win then return end

        local kind = split_kind(new_win)
        vim.api.nvim_win_close(new_win, true)

        local target = vim.t.last_editor_win
        if not (target and utils.is_real_window(target)
              and vim.api.nvim_win_get_tabpage(target) == vim.api.nvim_get_current_tabpage()) then
          target = utils.find_alternate_real_window(tree_win)
        end
        if target then
          vim.api.nvim_set_current_win(target)
          vim.cmd(kind == 'col' and 'split' or 'vsplit')
        else
          -- Only the tree is open: give it an empty editor window instead.
          vim.cmd('botright vnew')
        end
      end)
    end,
  })
end

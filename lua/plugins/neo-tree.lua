-- Neo-tree file explorer
return {
  'nvim-neo-tree/neo-tree.nvim',
  version = '*',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'nvim-tree/nvim-web-devicons',
    'MunifTanjim/nui.nvim',
  },
  lazy = false,
  keys = {
    { '\\', ':Neotree reveal<CR>', desc = 'NeoTree reveal', silent = true },
    { '<C-\\>', ':Neotree close<CR>', desc = 'NeoTree close', silent = true },
  },
  opts = {
    close_if_last_window = true,
    filesystem = {
      use_libuv_file_watcher = true,
      -- Keep Neo-tree's root and Vim's cwd in sync (sidebar uses :tcd).
      bind_to_cwd = true,
      window = {
        mappings = {
          ['.'] = 'set_root', -- cd into the directory under the cursor (file -> its parent)
          ['<bs>'] = 'navigate_up', -- cd to the parent directory
        },
      },
    },
  },
}

-- Treesitter: syntax highlighting and indentation
-- Uses the `main` branch of nvim-treesitter (the old `master` branch is frozen
-- and incompatible with Neovim >= 0.12). Parser installation requires the
-- `tree-sitter` CLI (pacman: tree-sitter-cli).
local parsers = { 'bash', 'c', 'cpp', 'lua', 'rust', 'javascript', 'typescript', 'python', 'vim', 'vimdoc', 'query' }

return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  lazy = false,
  build = ':TSUpdate',
  config = function()
    local ts = require('nvim-treesitter')
    ts.setup({})
    ts.install(parsers)

    vim.api.nvim_create_autocmd('FileType', {
      group = vim.api.nvim_create_augroup('user_treesitter', { clear = true }),
      callback = function(args)
        local buf = args.buf
        local lang = vim.treesitter.language.get_lang(vim.bo[buf].filetype)
        if not lang then
          return
        end
        -- Auto-install missing parsers (replacement for `auto_install = true`)
        if not vim.treesitter.language.add(lang) then
          if vim.tbl_contains(ts.get_available(), lang) then
            ts.install({ lang })
          end
          return
        end
        if pcall(vim.treesitter.start, buf, lang) then
          vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}

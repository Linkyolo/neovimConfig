-- Core Neovim options (Neovim 0.12 / 0.13 best practices)
-- Prefer `vim.o` over `vim.opt` for scalar options; reserve `vim.opt` for list/map operations.

vim.g.have_nerd_font = true

-- Line numbers & cursor
vim.o.number = true
vim.o.relativenumber = true
vim.o.cursorline = true
vim.o.scrolloff = 10
vim.o.smoothscroll = true
vim.o.signcolumn = 'yes'

-- Interaction & UX
vim.o.mouse = 'a'
vim.o.showmode = false
vim.o.confirm = true
vim.o.updatetime = 250
vim.o.timeoutlen = 300
vim.o.inccommand = 'split'
vim.o.winborder = 'rounded'

-- Reload files changed externally (Neovim 0.13 uses native fs-watchers for real-time updates,
-- ideal when AI CLIs like `agy` or `gemini` edit files in the background)
vim.o.autoread = true

-- Sync clipboard after UIEnter to avoid startup overhead
vim.schedule(function()
  vim.o.clipboard = 'unnamedplus'
end)

-- Indentation, undo & search
vim.o.breakindent = true
vim.o.undofile = true
vim.o.ignorecase = true
vim.o.smartcase = true

-- Splits
vim.o.splitright = true
vim.o.splitbelow = true

-- Whitespace visibility
vim.o.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

-- Native Treesitter folding (open all folds by default)
vim.o.foldmethod = 'expr'
vim.o.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
vim.o.foldtext = ''
vim.opt.fillchars:append 'fold: '
vim.o.foldlevelstart = 99

-- Diagnostics (Neovim 0.12+ requires signs via `vim.diagnostic.config` and `jump.on_jump`)
vim.diagnostic.config {
  update_in_insert = false,
  severity_sort = true,
  float = { border = 'rounded', source = 'if_many' },
  underline = { severity = { min = vim.diagnostic.severity.WARN } },
  signs = vim.g.have_nerd_font and {
    text = {
      [vim.diagnostic.severity.ERROR] = '󰅚 ',
      [vim.diagnostic.severity.WARN] = '󰀪 ',
      [vim.diagnostic.severity.INFO] = '󰋽 ',
      [vim.diagnostic.severity.HINT] = '󰌶 ',
    },
  } or {},
  virtual_text = {
    source = 'if_many',
    spacing = 2,
  },
  jump = {
    on_jump = function(_, bufnr)
      vim.diagnostic.open_float { bufnr = bufnr, scope = 'cursor', focus = false }
    end,
  },
}

-- Optional (Neovim 0.12/0.13 experimental): enable the redesigned message & cmdline UI (`ui2`)
-- that eliminates blocking "Press ENTER" prompts:
-- pcall(function() require('vim._core.ui2').enable {} end)

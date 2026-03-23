vim.opt.number = true
vim.opt.relativenumber = false
vim.opt.cursorline = true
vim.opt.signcolumn = "yes"
vim.opt.laststatus = 2
vim.opt.showtabline = 1
vim.opt.cmdheight = 1
-- vim.opt.colorcolumn = "" -- Linha vertical removida

-- Auto-refresh: Detecta mudanças no arquivo fora do Neovim
vim.opt.autoread = true
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold", "CursorHoldI" }, {
  command = "if mode() != 'c' | checktime | endif",
  pattern = { "*" },
})

vim.opt.backupcopy = "yes" -- It fixed the bun error on --watch --hot

vim.opt.encoding = "utf-8"
vim.opt.fileencoding = "utf-8"

vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.opt.autoindent = true
vim.opt.smartindent = true

-- Desativa backups e arquivos swap
vim.opt.backup = false
vim.opt.writebackup = false
vim.opt.swapfile = false

vim.opt.mouse = "a"
vim.opt.clipboard = "unnamedplus"
vim.opt.wrap = false
vim.opt.hlsearch = true
vim.opt.incsearch = true

-- Tenta manter o cursor mais ao centro no scroll
vim.opt.scrolloff = math.floor(vim.o.lines * 0.145)
vim.opt.sidescrolloff = math.floor(vim.o.columns * 0.08)

vim.opt.sessionoptions =
  "blank,buffers,curdir,help,tabpages,winsize,winpos,localoptions"

vim.cmd("syntax on")


-- restaura posição do cursor
vim.cmd([[
  autocmd BufReadPost * if line("'\"") > 0 && line("'\"") <= line("$") |
    \ exe "normal! g`\"" | endif
]])

-- highlight on yank
vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function()
    vim.highlight.on_yank({ higroup = "IncSearch", timeout = 1000 })
  end,
})

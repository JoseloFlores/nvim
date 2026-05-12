-- 1. DEFINIR LEADER PRIMERO QUE NADA
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- 2. OPCIONES GENERALES
vim.opt.background = "dark"
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.mouse = "a"
vim.opt.termguicolors = true
vim.opt.guifont = "DroidSansMono Nerd Font 11"

-- 3. INSTALACIÓN DE LAZY.NVIM
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- 4. CONFIGURACIÓN DE PLUGINS
require("lazy").setup({
  -- Temas
  { 'morhetz/gruvbox' },

  -- IDE
  { 'scrooloose/nerdtree' },
  { 'christoomey/vim-tmux-navigator' },
  { 'yggdroot/indentline' },
  { 'ryanoasis/vim-devicons' },
  { 'vim-airline/vim-airline' },
  { 'jiangmiao/auto-pairs' },
  { 'skywind3000/asyncrun.vim' },
  { 'vim-autoformat/vim-autoformat' },

  -- Agregamos Treesitter para evitar el error que te salió
  { 'nvim-treesitter/nvim-treesitter', build = ':TSUpdate' },
})

-- 5. CONFIGURACIÓN DE PLUGINS Y COLORES
vim.g.gruvbox_contrast_dark = "hard"
vim.cmd("colorscheme gruvbox")
vim.g.airline_powerline_fonts = 1
vim.g["airline#extensions#tabline#enabled"] = 1

-- 6. ATAJOS DE TECLADO (KEYMAPS)
local keymap = vim.keymap.set

-- NERDTree
keymap('n', '<leader>b', ':NERDTreeFind<CR>', { noremap = true, silent = true })
keymap('n', '<leader>w', ':w<CR>', { noremap = true, silent = true })
keymap('n', '<leader>q', ':q<CR>', { noremap = true, silent = true })
keymap('n', '<leader>x', ':x<CR>', { noremap = true, silent = true })

-- Python
keymap('n', '<leader>e', ':!python3 %<CR>', { noremap = true, silent = true })
keymap('n', '<leader>t', ':AsyncRun -mode=term -pos=bottom -rows=12 python3 %<CR>', { noremap = true, silent = true })

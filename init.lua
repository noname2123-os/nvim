local fn = vim.fn
local install_path = fn.stdpath('data')..'/site/pack/packer/start/packer.nvim'

if fn.empty(fn.glob(install_path)) > 0 then
  fn.system({'git', 'clone', '--depth', '1',
    'https://github.com/wbthomason/packer.nvim', install_path})
  vim.cmd [[packadd packer.nvim]]
end

-- Plugin list
require('packer').startup(function()
  use "olimorris/onedarkpro.nvim"
  use 'sheerun/vim-polyglot'
  use 'nvim-lua/plenary.nvim'
  use('MunifTanjim/prettier.nvim')
  use 'wbthomason/packer.nvim'          -- Packer manages itself
  use {'https://github.com/preservim/nerdtree', as = 'Nerd_Tree'}
  use { 'neovim/nvim-lspconfig' }
  use { 'williamboman/mason.nvim' }
  use { 'williamboman/mason-lspconfig.nvim' }
  use { 'jose-elias-alvarez/null-ls.nvim' }
  use { 'hrsh7th/nvim-cmp' }
  use { 'hrsh7th/cmp-nvim-lsp' }
  use {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    config = function()
        require("nvim-autopairs").setup {}
    end
  }

end)

vim.opt.clipboard = "unnamedplus"
vim.cmd.colorscheme("onedark_dark")
vim.cmd([[ hi Normal guibg=NONE ]])
vim.opt.relativenumber = true
vim.opt.number = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.lsp.enable('pyright', 'typescript',"vscode-html-language-server", "css-language-server")
vim.keymap.set('n', 'n', ':Prettier<CR>')
vim.keymap.set('n', 'f', ':NERDTreeFind<CR>')
vim.keymap.set('n', 'x', ':q<CR>')
vim.lsp.log.set_level('debug')
vim.o.laststatus = 2


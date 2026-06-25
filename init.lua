vim.g.mapleader = ' '

vim.o.nu = true
vim.o.rnu = true
vim.o.swapfile = false
vim.o.backup = false
vim.o.winborder = 'rounded'
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.softtabstop = 4
vim.o.expandtab = true
vim.o.smartindent = true
vim.o.wrap = false
vim.o.hlsearch = true
vim.o.incsearch = true
vim.o.termguicolors = true
vim.o.scrolloff = 24
vim.o.signcolumn = "yes"
vim.o.updatetime = 50
vim.o.colorcolumn = "80"
vim.o.autocomplete = true
vim.o.complete = '.^10,w^10,b^10,u^10'
vim.o.completeopt = 'popup,menuone'

vim.keymap.set('i', 'jj', '<ESC>')
vim.keymap.set('n', '-', '<CMD>Oil<CR>')
vim.keymap.set('n', '<LEADER>ff', '<CMD>Pick files<CR>')
vim.keymap.set('n', '<LEADER>fh', '<CMD>Pick help<CR>')
vim.keymap.set('n', '<LEADER>so', '<CMD>update<CR><CMD>source<CR>')
vim.keymap.set('n', '<LEADER>lf', vim.lsp.buf.format)
vim.keymap.set('n', '<LEADER>r', vim.lsp.buf.rename)
vim.keymap.set('n', '<LEADER>mm', '<CMD>Mason<CR>')
vim.keymap.set({ 'n', 's', 'x' }, '<LEADER>y', '"+y<CR>')
vim.keymap.set({ 'n', 's', 'x' }, '<LEADER>p', '"+p<CR>')
vim.keymap.set({ 'n', 's', 'x' }, '<LEADER>nh', '<CMD>nohl<CR>')
vim.keymap.set('n', '<LEADER>x', vim.diagnostic.open_float)
vim.keymap.set('n', "<leader>a/", "<cmd>Aider toggle<cr>")
vim.keymap.set({ 'n', 'v' }, "<leader>as", "<cmd>Aider send<cr>")
vim.keymap.set('n', "<leader>ac", "<cmd>Aider command<cr>")
vim.keymap.set('n', "<leader>ab", "<cmd>Aider buffer<cr>")
vim.keymap.set('n', "<leader>a+", "<cmd>Aider add<cr>")
vim.keymap.set('n', "<leader>a-", "<cmd>Aider drop<cr>")
vim.keymap.set('n', "<leader>ar", "<cmd>Aider add readonly<cr>")
vim.keymap.set('n', "<leader>aR", "<cmd>Aider reset<cr>")

vim.keymap.set(
  "n",
  "<leader>a",
  function()
    vim.cmd.RustLsp('codeAction')
  end,
  { silent = true, buffer = bufnr }
)

vim.pack.add({
    { src = 'https://github.com/stevearc/oil.nvim' },
    { src = 'https://github.com/nvim-mini/mini.pick' },
    { src = 'https://github.com/mason-org/mason.nvim' },
    { src = 'https://github.com/catppuccin/nvim' },
    { src = 'https://github.com/mrcjkb/rustaceanvim' },
    { src = 'https://github.com/neovim/nvim-lspconfig' },
    { src = 'https://github.com/nvim-tree/nvim-web-devicons' },
    { src = 'https://github.com/folke/snacks.nvim' },
    { src = 'https://github.com/GeorgesAlkhouri/nvim-aider' },
})

require 'mason'.setup()
require 'mini.pick'.setup()
require 'catppuccin'.setup()
require 'oil'.setup({
	lsp_file_methods = {
		enabled = true,
		timeout_ms = 1000,
		autosave_changes = true,
	},
	columns = {
		"icon",
		"permissions",
        "size",
        "mtime",
	},
	float = {
		max_width = 0.7,
		max_height = 0.6,
		border = "rounded",
	},
    view_options ={
        show_hidden = true,
    },
})

vim.cmd('colorscheme catppuccin')

vim.lsp.enable({ 'lua_ls' })

-- ========================================================
-- Neovim main configuration (init.lua) for BizarreWind
-- ========================================================

-- Ensure lazy.nvim is installed
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	local lazy_repo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazy_repo, lazypath })
	if vim.v.shell_error ~= 0 then
		error("Error cloning lazy.nvim:\n" .. out)
	end
end

-- Add lazy.nvim to runtime path
vim.opt.rtp:prepend(lazypath)

-- =====================
-- Plugins (Lazy.nvim)
-- =====================
require("lazy").setup({
	-- UI / Themes
	require("bizarrewind.plugins.lualine"),
	require("bizarrewind.plugins.rose-pine"),
	-- Git integration
	require("bizarrewind.plugins.gitsigns"),
	-- Key helpers
	require("bizarrewind.plugins.which-key"),
	-- Fuzzy finder
	require("bizarrewind.plugins.telescope"),
	-- LSP & formatting
	require("bizarrewind.plugins.lspconfig"),
	require("bizarrewind.plugins.conform"),
	-- Completion
	require("bizarrewind.plugins.blink-cmp"),
	-- TODO comments
	require("bizarrewind.plugins.todo-comments"),
	-- Treesitter & syntax
	require("bizarrewind.plugins.treesitter"),
	require("bizarrewind.plugins.mini"),
	-- Debugging
	require("bizarrewind.plugins.debug"),
	-- Visual aids
	require("bizarrewind.plugins.indent_line"),
	require("bizarrewind.plugins.autopairs"),
	-- Productivity
	require("bizarrewind.plugins.harpoon"),
	-- Add more plugins here
}, {
	ui = {
		icons = vim.g.have_nerd_font and {} or {
			cmd = "⌘",
			config = "🛠",
			event = "📅",
			ft = "📂",
			init = "⚙",
			keys = "🗝",
			plugin = "🔌",
			runtime = "💻",
			require = "🌙",
			start = "🚀",
			task = "📌",
			lazy = "💤",
		},
	},
})
-- =====================
-- Core Configs
-- =====================
require("bizarrewind.options") -- General options (tabs, line numbers, etc.)
require("bizarrewind.keymaps") -- Key mappings
require("bizarrewind.transparent_bg") -- Transparent background setup
require("bizarrewind.autoexec") -- Auto commands / autocmds
require("bizarrewind.floaterminal") -- Floating terminal integration
require("bizarrewind.neovide")

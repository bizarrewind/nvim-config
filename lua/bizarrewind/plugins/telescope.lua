return {
	{ -- Fuzzy Finder (files, LSP, etc)
		"nvim-telescope/telescope.nvim",
		branch = "0.1.x",
		event = "VimEnter",
		dependencies = {
			"nvim-lua/plenary.nvim",
			{ -- FZF native extension for faster search
				"nvim-telescope/telescope-fzf-native.nvim",
				build = "make",
				cond = function()
					return vim.fn.executable("make") == 1
				end,
			},
			"nvim-telescope/telescope-ui-select.nvim", -- for vim.ui.select
			{ "nvim-tree/nvim-web-devicons", enabled = vim.g.have_nerd_font }, -- icons
		},
		config = function()
			local telescope = require("telescope")
			local themes = require("telescope.themes")
			local builtin = require("telescope.builtin")

			-- Telescope setup
			telescope.setup({
				defaults = {
					winblend = 0,
					file_ignore_patterns = { "%.class$", "%.out" }, -- ignore files
					sorting_strategy = "ascending", -- top-to-bottom selection
					scroll_strategy = "limit", -- stop at top/bottom
					layout_strategy = "horizontal",
					layout_config = { prompt_position = "bottom" },
					mappings = { -- keymaps inside Telescope
						i = { ["<C-j>"] = "move_selection_next", ["<C-k>"] = "move_selection_previous" },
						n = { ["<C-j>"] = "move_selection_next", ["<C-k>"] = "move_selection_previous" },
					},
				},
				extensions = { ["ui-select"] = themes.get_dropdown() }, -- dropdown for ui-select
			})

			-- Load extensions
			pcall(telescope.load_extension, "fzf")
			pcall(telescope.load_extension, "ui-select")

			-- Keymaps for Telescope pickers
			local map_opts = { noremap = true, silent = true }
			vim.keymap.set("n", "<leader>sh", builtin.help_tags, map_opts) -- search help
			vim.keymap.set("n", "<leader>sk", builtin.keymaps, map_opts) -- search keymaps
			vim.keymap.set("n", "<leader>sf", builtin.find_files, map_opts) -- search files
			vim.keymap.set("n", "<leader>ss", builtin.builtin, map_opts) -- pick builtin
			vim.keymap.set("n", "<leader>sw", builtin.grep_string, map_opts) -- current word
			vim.keymap.set("n", "<leader>sg", builtin.live_grep, map_opts) -- live grep
			vim.keymap.set("n", "<leader>sd", builtin.diagnostics, map_opts) -- diagnostics
			vim.keymap.set("n", "<leader>sr", builtin.resume, map_opts) -- resume last picker
			vim.keymap.set("n", "<leader>s.", builtin.oldfiles, map_opts) -- recent files
			vim.keymap.set("n", "<leader><leader>", builtin.buffers, map_opts) -- buffers

			-- Fuzzy find in current buffer
			vim.keymap.set("n", "<leader>/", function()
				builtin.current_buffer_fuzzy_find(themes.get_dropdown({ winblend = 10, previewer = false }))
			end, map_opts)

			-- Live grep in open files
			vim.keymap.set("n", "<leader>s/", function()
				builtin.live_grep({ grep_open_files = true, prompt_title = "Live Grep in Open Files" })
			end, map_opts)

			-- Search Neovim config files
			vim.keymap.set("n", "<leader>sn", function()
				builtin.find_files({ cwd = vim.fn.stdpath("config") })
			end, map_opts)
		end,
	},
}

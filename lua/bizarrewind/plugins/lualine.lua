return {
	"nvim-lualine/lualine.nvim",
	opts = {
		options = {
			theme = "auto",
			icons_enabled = true,
			component_separators = { left = " ", right = " " },
			section_separators = { left = "", right = "" },
			globalstatus = true,
		},
		sections = {
			lualine_a = { "mode" },
			lualine_b = { "branch" },
			lualine_c = { { "buffers", show_filename_only = true } },
			lualine_x = { "fileformat  ", "filetype" },
			lualine_y = { "progress" },
			lualine_z = { "location" },
		},
		inactive_sections = {
			lualine_a = {},
			lualine_b = {},
			lualine_c = { { "buffers", show_filename_only = true } },
			lualine_x = {},
			lualine_y = {},
			lualine_z = {},
		},
		extensions = {},
	},
	config = function(_, opts)
		require("lualine").setup(opts)

		-- Make statusline transparent
		vim.api.nvim_set_hl(0, "StatusLine", { bg = "none" })
		vim.api.nvim_set_hl(0, "StatusLineNC", { bg = "none", fg = "#888888" }) -- optional gray for inactive
		-- Make buffer background transparent
		vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
		vim.api.nvim_set_hl(0, "NormalNC", { bg = "none" })
	end,
}

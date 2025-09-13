require("bizarrewind")

vim.o.shell = "/bin/zsh"
-- From Priomogen
-- vim.api.nvim_set_hl(0,"Normal",{bg = "none"}_
-- vim.api.nvim_set_hl(0,"NormalFloat",{bg = "none"})
---- The Neovide-specific configuration block
-- Make floating window borders and backgrounds transparent
vim.api.nvim_set_hl(0, "FloatBorder", { bg = "NONE" })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "NONE" })
vim.api.nvim_set_hl(0, "TelescopeBorder", { bg = "NONE" })
vim.api.nvim_set_hl(0, "TelescopeNormal", { bg = "NONE" })

if not vim.g.neovide then
	return
end
vim.g.neovide_opacity = 0.9 -- overall transparency
vim.g.transparency = 0.9 -- for other plugins that check this
-- =====================
-- Font
-- =====================
vim.opt.guifont = "JetBrainsMono Nerd Font:h15" -- font + size (15)
-- You can change "JetBrainsMono Nerd Font" to your preferred font
-- =====================
-- Cursor
-- =====================
vim.g.neovide_cursor_animation_length = 0.05
vim.g.neovide_cursor_trail_length = 0.9
vim.g.neovide_cursor_antialiasing = true
vim.g.neovide_cursor_vfx_mode = "pixiedust" -- modes: railgun, torpedo, pixiedust, sonicboom, ripple, wireframe
-- =====================
-- Scrolling & Refresh
-- =====================
vim.g.neovide_scroll_animation_length = 0.1
vim.g.neovide_refresh_rate = 60
vim.g.neovide_refresh_rate_idle = 5
-- =====================
-- Keybindings
-- =====================
-- Toggle fullscreen with F11
vim.keymap.set("n", "<F11>", function()
	vim.g.neovide_fullscreen = not vim.g.neovide_fullscreen
end, { desc = "Toggle Neovide fullscreen" })

-- =====================
-- Optional: Smooth cursor hiding
-- =====================
vim.g.neovide_hide_mouse_when_typing = true
vim.g.neovide_floating_blur_amount_x = 2.0
vim.g.neovide_floating_blur_amount_y = 2.0
-- =====================
-- Optional: Window padding
-- =====================
vim.g.neovide_padding_top = 20
vim.g.neovide_padding_right = 10
vim.g.neovide_padding_left = 10

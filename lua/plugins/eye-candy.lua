-- ================================================================================================
-- TITLE : eye candy
-- ABOUT : rainbow brackets and a floating file name in the corner of every window.
-- LINKS :
--   > github : https://gitlab.com/HiPhish/rainbow-delimiters.nvim
--   > github : https://github.com/b0o/incline.nvim
-- ================================================================================================

return {
	{ "HiPhish/rainbow-delimiters.nvim", event = { "BufReadPost", "BufNewFile" } },

	{
		"b0o/incline.nvim",
		event = "BufReadPre",
		config = function()
			local c = require("catppuccin.palettes").get_palette("mocha")
			local devicons = require("nvim-web-devicons")
			require("incline").setup({
				window = { padding = 0, margin = { horizontal = 1, vertical = 0 } },
				hide = { cursorline = true },
				render = function(props)
					local name = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(props.buf), ":t")
					if name == "" then
						name = "[No Name]"
					end
					local icon, color = devicons.get_icon_color(name)
					local modified = vim.bo[props.buf].modified
					return {
						{ "", guifg = c.surface0 },
						icon and { icon .. " ", guifg = color, guibg = c.surface0 } or "",
						{ name, gui = modified and "bold,italic" or "bold", guifg = c.text, guibg = c.surface0 },
						modified and { " ●", guifg = c.peach, guibg = c.surface0 } or "",
						{ "", guifg = c.surface0 },
					}
				end,
			})
		end,
	},
}

-- ================================================================================================
-- TITLE : catppuccin (mocha)
-- ABOUT : the colourscheme, transparent so the terminal blur and wallpaper show through.
--         nightfox stays installed (lazy) so the old duskfox look is one `:colorscheme` away.
-- LINKS :
--   > github : https://github.com/catppuccin/nvim
--   > github : https://github.com/EdenEast/nightfox.nvim
-- ================================================================================================

return {
	{
		"catppuccin/nvim",
		name = "catppuccin",
		lazy = false,
		priority = 1000, -- must load before any other plugin draws
		opts = {
			flavour = "mocha",
			transparent_background = true,
			term_colors = true,
			float = { transparent = true, solid = false },
			styles = {
				comments = { "italic" },
				keywords = { "bold", "italic" },
				functions = { "bold" },
				types = { "italic" },
			},
			custom_highlights = function(c)
				return {
					-- Visual / cursor line need a real background on a transparent scheme
					Visual = { bg = c.surface1 },
					CursorLine = { bg = c.surface0 },
					CursorLineNr = { fg = c.mauve, style = { "bold" } },
					WinSeparator = { fg = c.surface1 },
					FloatBorder = { fg = c.mauve },
					FloatTitle = { fg = c.base, bg = c.mauve, style = { "bold" } },
					NvimTreeWinSeparator = { fg = c.surface0 },
					SnacksDashboardHeader = { fg = c.mauve },
					SnacksDashboardIcon = { fg = c.sky },
					SnacksDashboardKey = { fg = c.peach, style = { "bold" } },
					SnacksDashboardDesc = { fg = c.text },
					SnacksDashboardTitle = { fg = c.pink, style = { "bold" } },
					SnacksDashboardFooter = { fg = c.overlay1, style = { "italic" } },
				}
			end,
			integrations = {
				bufferline = true,
				fzf = true,
				gitsigns = true,
				mason = true,
				mini = { enabled = true },
				native_lsp = { enabled = true, underlines = { errors = { "undercurl" }, warnings = { "undercurl" } } },
				noice = true,
				nvimtree = true,
				rainbow_delimiters = true,
				snacks = { enabled = true, indent_scope_color = "mauve" },
				treesitter = true,
				treesitter_context = true,
				which_key = true,
				lsp_trouble = true,
				cmp = true,
			},
		},
		config = function(_, opts)
			require("catppuccin").setup(opts)
			vim.cmd.colorscheme("catppuccin")
		end,
	},

	-- The previous scheme, kept for `:colorscheme duskfox`
	{ "EdenEast/nightfox.nvim", lazy = true, opts = { options = { transparent = true } } },
}

-- ================================================================================================
-- TITLE : mini.nvim
-- ABOUT : a library of small, independent modules. Each is enabled and configured on its own.
-- LINKS :
--   > github : https://github.com/echasnovski/mini.nvim
-- ================================================================================================

return {
	-- Extended and improved `a`/`i` text objects
	{ "echasnovski/mini.ai", version = "*", event = "VeryLazy", opts = {} },

	-- `gc` comment operator, treesitter-aware
	{ "echasnovski/mini.comment", version = "*", event = "VeryLazy", opts = {} },

	-- Move lines and selections with Alt+hjkl
	{ "echasnovski/mini.move", version = "*", event = "VeryLazy", opts = {} },

	-- Add, delete and replace surroundings (`sa`, `sd`, `sr`)
	{ "echasnovski/mini.surround", version = "*", event = "VeryLazy", opts = {} },

	-- Underline other occurrences of the word under the cursor
	{
		"echasnovski/mini.cursorword",
		version = "*",
		event = "VeryLazy",
		opts = { delay = 300 },
	},

	-- Auto-close brackets and quotes
	{ "echasnovski/mini.pairs", version = "*", event = "InsertEnter", opts = {} },

	-- Highlight and trim trailing whitespace
	{ "echasnovski/mini.trailspace", version = "*", event = "VeryLazy", opts = {} },

	-- Delete a buffer without destroying the window layout
	{ "echasnovski/mini.bufremove", version = "*", lazy = true },

}

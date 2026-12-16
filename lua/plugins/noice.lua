-- ================================================================================================
-- TITLE : noice.nvim
-- ABOUT : moves the command line, search and messages into floating popups in the centre.
-- LINKS :
--   > github : https://github.com/folke/noice.nvim
-- ================================================================================================

return {
	"folke/noice.nvim",
	event = "VeryLazy",
	dependencies = { "MunifTanjim/nui.nvim" },
	opts = {
		cmdline = { view = "cmdline_popup" },
		lsp = {
			override = {
				["vim.lsp.util.convert_input_to_markdown_lines"] = true,
				["vim.lsp.util.stylize_markdown"] = true,
				["cmp.entry.get_documentation"] = true,
			},
			progress = { enabled = true },
		},
		presets = {
			bottom_search = false,
			command_palette = true, -- cmdline and its completion menu together, centred
			long_message_to_split = true,
			lsp_doc_border = true,
		},
		routes = {
			-- hide "written" messages
			{ filter = { event = "msg_show", kind = "", find = "written" }, opts = { skip = true } },
		},
	},
}

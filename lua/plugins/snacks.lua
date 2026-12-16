-- ================================================================================================
-- TITLE : snacks.nvim
-- ABOUT : the start screen, notifications, animated indent guides, smooth scrolling and
--         prettier `vim.ui.input` prompts, all from one plugin.
-- LINKS :
--   > github : https://github.com/folke/snacks.nvim
-- ================================================================================================

return {
	"folke/snacks.nvim",
	priority = 900,
	lazy = false,
	opts = {
		bigfile = { enabled = true },
		quickfile = { enabled = true },
		input = { enabled = true },
		scroll = { enabled = true },
		notifier = { enabled = true, timeout = 3000, style = "fancy" },
		indent = {
			enabled = true,
			indent = { char = "▏" },
			scope = { char = "▏", underline = false },
			animate = { style = "out", duration = { step = 15, total = 250 } },
		},
		dashboard = {
			enabled = true,
			width = 62,
			preset = {
				header = table.concat({
					"██╗     ███████╗██╗   ██╗██████╗  ██████╗ ██╗  ██╗ ██████╗ ",
					"██║     ██╔════╝██║   ██║██╔══██╗██╔═══██╗██║ ██╔╝██╔═══██╗",
					"██║     ███████╗██║   ██║██║  ██║██║   ██║█████╔╝ ██║   ██║",
					"██║     ╚════██║██║   ██║██║  ██║██║   ██║██╔═██╗ ██║   ██║",
					"███████╗███████║╚██████╔╝██████╔╝╚██████╔╝██║  ██╗╚██████╔╝",
					"╚══════╝╚══════╝ ╚═════╝ ╚═════╝  ╚═════╝ ╚═╝  ╚═╝ ╚═════╝ ",
					"",
					"        ─── build guardrails for autonomous agents ───",
				}, "\n"),
				keys = {
					{ icon = " ", key = "f", desc = "Find file", action = "<Cmd>FzfLua files<CR>" },
					{ icon = " ", key = "n", desc = "New file", action = "<Cmd>ene | startinsert<CR>" },
					{ icon = " ", key = "g", desc = "Find text", action = "<Cmd>FzfLua live_grep<CR>" },
					{ icon = " ", key = "r", desc = "Recent files", action = "<Cmd>FzfLua oldfiles<CR>" },
					{ icon = " ", key = "c", desc = "Config", action = "<Cmd>edit $MYVIMRC<CR>" },
					{ icon = "󰒲 ", key = "l", desc = "Lazy", action = "<Cmd>Lazy<CR>" },
					{ icon = " ", key = "m", desc = "Mason", action = "<Cmd>Mason<CR>" },
					{ icon = " ", key = "q", desc = "Quit", action = "<Cmd>qa<CR>" },
				},
			},
			sections = {
				{ section = "header" },
				{ section = "keys", gap = 1, padding = 1 },
				{ section = "startup" },
				{
					pane = 2,
					section = "terminal",
					cmd = "pokemon-colorscripts -n gengar --no-title; sleep 0.3",
					height = 19,
					padding = 2,
					indent = 12,
					enabled = function()
						return vim.fn.executable("pokemon-colorscripts") == 1
					end,
				},
				{ pane = 2, icon = " ", title = "Recent Files", section = "recent_files", limit = 5, indent = 2, padding = 1 },
				{ pane = 2, icon = " ", title = "Projects", section = "projects", limit = 4, indent = 2, padding = 1 },
			},
		},
	},
	keys = {
		{ "<leader>un", function() Snacks.notifier.hide() end, desc = "Dismiss notifications" },
		{ "<leader>nh", function() Snacks.notifier.show_history() end, desc = "Notification history" },
		{ "<leader>z", function() Snacks.zen() end, desc = "Zen mode" },
		{ "<leader>.", function() Snacks.scratch() end, desc = "Scratch buffer" },
	},
}

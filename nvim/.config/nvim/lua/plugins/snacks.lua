-- Utility bundle: dashboard, indent guides, notifications, floating
-- terminal, zen mode, and a lazygit popup (lazygit is already on PATH
-- via brew). Kept to a modest subset, not the full snacks feature set.
local icons = require("icons")

return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	opts = {
		dashboard = {
			enabled = true,
			preset = icons.mode ~= "nerd" and {
				keys = {
					{ icon = "·", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
					{ icon = "·", key = "n", desc = "New File", action = ":ene | startinsert" },
					{ icon = "·", key = "g", desc = "Find Text", action = ":lua Snacks.dashboard.pick('live_grep')" },
					{ icon = "·", key = "r", desc = "Recent Files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
					{ icon = "·", key = "c", desc = "Config", action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})" },
					{ icon = "·", key = "L", desc = "Lazy", action = ":Lazy" },
					{ icon = "·", key = "q", desc = "Quit", action = ":qa" },
				},
			} or nil,
			sections = {
				{ section = "header" },
				{ section = "keys", gap = 1, padding = 1 },
				{ section = "startup" },
			},
		},
		indent = { enabled = true },
		notifier = {
			enabled = true,
			icons = icons.mode ~= "nerd" and {
				error = icons.diagnostics.error,
				warn = icons.diagnostics.warn,
				info = icons.diagnostics.info,
				debug = icons.diagnostics.hint,
				trace = "◦",
			} or nil,
		},
		lazygit = { enabled = true },
		terminal = { enabled = true },
		zen = { enabled = true },
	},
	keys = {
		{
			"<leader>gg",
			function()
				Snacks.lazygit()
			end,
			desc = "Lazygit",
		},
		{
			"<leader>zz",
			function()
				Snacks.zen()
			end,
			desc = "Zen mode",
		},
		{
			"<leader>tt",
			function()
				Snacks.terminal()
			end,
			desc = "Terminal",
		},
	},
}

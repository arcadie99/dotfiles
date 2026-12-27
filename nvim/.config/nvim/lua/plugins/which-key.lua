return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	keys = {
		{ "<leader>?", function() require("which-key").show() end, desc = "All keymaps (which-key)" },
	},
	opts = function()
		if require("icons").mode == "nerd" then
			return {}
		end
		return {
			icons = {
				mappings = false,
				breadcrumb = ">>",
				separator = "→",
				group = "+",
				keys = {
					Up = "↑", Down = "↓", Left = "←", Right = "→",
					C = "C-", M = "M-", D = "D-", S = "S-",
					CR = "↵", Esc = "⎋", ScrollWheelDown = "↓", ScrollWheelUp = "↑",
					NL = "↵", BS = "⌫", Space = "␣", Tab = "⇥",
					F1 = "F1", F2 = "F2", F3 = "F3", F4 = "F4", F5 = "F5", F6 = "F6",
					F7 = "F7", F8 = "F8", F9 = "F9", F10 = "F10", F11 = "F11", F12 = "F12",
				},
			},
		}
	end,
}

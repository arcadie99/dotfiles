-- Renders Markdown (headings, tables, lists, code blocks) inside the buffer.
-- Toggle raw/rendered with :RenderMarkdown toggle.
-- Frontmatter (--- YAML / +++ TOML) is highlighted via the yaml/toml
-- treesitter parsers and delimited by render-markdown's `dash` lines.
local icons = require("icons")
local nerd = icons.mode == "nerd"

local opts = {}

if not nerd then
	-- Default heading icons/signs are Nerd Font glyphs and render as "?"
	-- without a patched font. Use plain Unicode instead.
	opts.heading = {
		icons = { "◉ ", "○ ", "✸ ", "✿ ", "◆ ", "◇ " },
		sign = false,
	}
	opts.code = { sign = false }
end

return {
	"MeanderingProgrammer/render-markdown.nvim",
	dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
	ft = { "markdown" },
	opts = opts,
}

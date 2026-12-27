-- Makes the Markdown properties block (--- YAML / +++ TOML frontmatter)
-- visually distinct: its own background and keys coloured apart from values.
local M = {}

local ns = vim.api.nvim_create_namespace("frontmatter_bg")

local function set_hl()
	local code = vim.api.nvim_get_hl(0, { name = "RenderMarkdownCode", link = false })
	vim.api.nvim_set_hl(0, "FrontmatterBg", { bg = code.bg or "#2c313c" })
	-- Keys blue, values keep the theme's string colour.
	vim.api.nvim_set_hl(0, "@property.toml", { link = "Function" })
	vim.api.nvim_set_hl(0, "@property.yaml", { link = "Function" })
end

local function paint(buf)
	if not vim.api.nvim_buf_is_valid(buf) then
		return
	end
	vim.api.nvim_buf_clear_namespace(buf, ns, 0, -1)
	local ok, parser = pcall(vim.treesitter.get_parser, buf, "markdown")
	if not ok or not parser then
		return
	end
	local root = parser:parse()[1]:root()
	for node in root:iter_children() do
		local t = node:type()
		if t == "plus_metadata" or t == "minus_metadata" then
			local srow, _, erow, ecol = node:range()
			if ecol == 0 then
				erow = erow - 1
			end
			for row = srow, erow do
				vim.api.nvim_buf_set_extmark(buf, ns, row, 0, {
					line_hl_group = "FrontmatterBg",
					priority = 10,
				})
			end
		end
	end
end

function M.setup()
	set_hl()
	local group = vim.api.nvim_create_augroup("frontmatter_bg", { clear = true })
	vim.api.nvim_create_autocmd("ColorScheme", { group = group, callback = set_hl })
	vim.api.nvim_create_autocmd({ "FileType", "BufEnter", "TextChanged", "InsertLeave" }, {
		group = group,
		pattern = { "markdown", "*.md" },
		callback = function(args)
			if vim.bo[args.buf].filetype == "markdown" then
				paint(args.buf)
			end
		end,
	})
end

return M

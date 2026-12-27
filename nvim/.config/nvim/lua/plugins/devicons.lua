-- File-type glyphs come from nvim-web-devicons and need a Nerd Font. Unless
-- NVIM_NERD_FONT=1, replace every one with a plain dot so macOS Terminal.app
-- renders them (see lua/icons.lua).
return {
	"nvim-tree/nvim-web-devicons",
	config = function()
		local devicons = require("nvim-web-devicons")
		devicons.setup({ default = true })
		if require("icons").mode == "nerd" then
			return
		end
		local glyph = require("icons").mode == "ascii" and "-" or "·"
		local plain = {}
		for name, def in pairs(devicons.get_icons()) do
			plain[name] = vim.tbl_extend("force", def, { icon = glyph })
		end
		devicons.set_icon(plain)
		devicons.set_default_icon(glyph)
	end,
}

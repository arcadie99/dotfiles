local M = {}

-- Icon modes (env vars):
--   default            plain Unicode symbols (render in macOS Terminal.app, no special font)
--   NVIM_NERD_FONT=1   Nerd Font glyphs (needs a patched font)
--   NVIM_USE_ASCII=1   ASCII only
local use_ascii = os.getenv("NVIM_USE_ASCII") == "1"
local use_nerd = os.getenv("NVIM_NERD_FONT") == "1"
M.mode = use_ascii and "ascii" or (use_nerd and "nerd" or "unicode")

if use_ascii then
    M.ui = {
        folder_closed = "[+]",
        folder_open = "[-]",
        folder_empty = "[ ]",
        file = "-",
        default = "*",
    }

    M.git = {
        added = "+",
        modified = "~",
        deleted = "-",
        renamed = ">",
        untracked = "?",
        ignored = "!",
        unstaged = "U",
        staged = "S",
        conflict = "X",
    }

    M.diagnostics = {
        error = "E",
        warn = "W",
        hint = "H",
        info = "I",
    }

    M.kinds = {
        Text = "T",
        Method = "M",
        Function = "F",
        Constructor = "C",
        Field = "Fd",
        Variable = "V",
        Class = "Cl",
        Interface = "I",
        Module = "Md",
        Property = "P",
        Unit = "U",
        Value = "Val",
        Enum = "E",
        Keyword = "K",
        Snippet = "Snip",
        Color = "Col",
        File = "F",
        Reference = "Ref",
        Folder = "Dir",
        EnumMember = "EM",
        Constant = "Const",
        Struct = "St",
        Event = "Ev",
        Operator = "Op",
        TypeParameter = "TP",
    }

    M.misc = {
        dots = "...",
        arrow_right = ">",
        arrow_left = "<",
        check = "OK",
        close = "X",
        separator = "|",
        branch = "@",
    }
elseif not use_nerd then
    M.ui = {
        folder_closed = "▸",
        folder_open = "▾",
        folder_empty = "▹",
        file = "·",
        default = "·",
    }

    M.git = {
        added = "✚",
        modified = "✱",
        deleted = "✖",
        renamed = "➜",
        untracked = "★",
        ignored = "◌",
        unstaged = "✗",
        staged = "✓",
        conflict = "‼",
    }

    M.diagnostics = {
        error = "✖",
        warn = "▲",
        hint = "●",
        info = "ℹ",
    }

    M.kinds = {
        Text = "T",
        Method = "ƒ",
        Function = "ƒ",
        Constructor = "⊕",
        Field = "◦",
        Variable = "𝑥",
        Class = "◆",
        Interface = "◇",
        Module = "▣",
        Property = "◦",
        Unit = "U",
        Value = "=",
        Enum = "≡",
        Keyword = "κ",
        Snippet = "✂",
        Color = "◉",
        File = "·",
        Reference = "↗",
        Folder = "▸",
        EnumMember = "≡",
        Constant = "π",
        Struct = "▭",
        Event = "↯",
        Operator = "±",
        TypeParameter = "τ",
    }

    M.misc = {
        dots = "…",
        arrow_right = "→",
        arrow_left = "←",
        check = "✓",
        close = "✕",
        separator = "│",
        branch = "⎇",
    }
else
    M.ui = {
        folder_closed = "",
        folder_open = "",
        folder_empty = "",
        file = "",
        default = "",
    }

    M.git = {
        added = "",
        modified = "",
        deleted = "",
        renamed = "➜",
        untracked = "★",
        ignored = "◌",
        unstaged = "✗",
        staged = "✓",
        conflict = "",
    }

    M.diagnostics = {
        error = "",
        warn = "",
        hint = "",
        info = "",
    }

    M.kinds = {
        Text = "",
        Method = "",
        Function = "",
        Constructor = "",
        Field = "",
        Variable = "",
        Class = "ﴯ",
        Interface = "",
        Module = "",
        Property = "襁",
        Unit = "",
        Value = "",
        Enum = "",
        Keyword = "",
        Snippet = "",
        Color = "",
        File = "",
        Reference = "",
        Folder = "",
        EnumMember = "",
        Constant = "",
        Struct = "",
        Event = "",
        Operator = "",
        TypeParameter = "",
    }

    M.misc = {
        dots = "…",
        arrow_right = "",
        arrow_left = "",
        check = "",
        close = "",
        separator = "│",
        branch = "\u{e0a0}",
    }
end

return M

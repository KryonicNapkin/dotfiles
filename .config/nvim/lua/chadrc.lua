-- This file needs to have same structure as nvconfig.lua 
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :( 

---@type ChadrcConfig
local M = {}

M.base46 = {
	theme = "onedark",
    changed_themes = {
        onedark = {
            base_16 = {
                base00 = "#282C34",
                base0F = "#ABB2BF",
                base03 = "#5C6370",
                -- base0A = "#D19A66"
            },
            base_30 = {
                dark_purple = "#C678DD"
            },
        },
    },
	hl_override = {
        Include = { bold = true, fg = "dark_purple" },
        Define = { bold = true, fg = "dark_purple" },
        ["@keyword.directive.define"] = { bold = true, fg = "dark_purple"},
        ["@keyword.directive"] = { bold = true, fg = "dark_purple" },

        Macro = { bold = false, fg = "base09" },
        ["@constant.macro"] = { bold = false, fg = "base09" },
        ["@function.macro"] = { bold = true, fg = "base09" },

        type = { bold = false, fg = "base09" },
        Typedef = { bold = false, fg = "yellow" },
        ["@type.builtin"] = { bold = false, fg = "base09" },
        ["@type"] = { bold = false, fg = "base09" },

        ["@string.escape"] = { bold = false, fg = "green" },

        ["@variable.member"] = { bold = false, fg = "white" },
        ["@property"] = { bold = false, fg = "white" },

        ["@character"] = { fg = "base09" },

        ["@keyword.return"] = { bold = true, fg = "dark_purple" },
        ["@keyword.repeat"] = { bold = false, fg = "dark_purple" },
        Label = { bold = false, fg = "base0C" },

        CmpPmenu = { bg = "base00" },

		Comment = { italic = true },
		["@comment"] = { italic = true },

        PreProc = { bold = true, fg = "dark_purple" },
        NormalFloat = {bold = false, bg = "one_bg" }
	},
}

M.colorify = {
    enabled = true,
    mode = "virtual", -- fg, bg, virtual
    virt_text = "",
    highlight = { hex = true, lspvars = true },
}

M.ui = {
    tabufline = { lazyload = false },
    statusline = {
        theme = "default",
        separator_style = "default",
        order = { "mode", "f", "git", "%=", "lsp_msg", "%=", "lsp", "cwd"},
        modules = { f = "%F" }
    },
}

return M

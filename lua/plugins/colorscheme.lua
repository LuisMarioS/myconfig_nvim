return {
    "navarasu/onedark.nvim",
    lazy = false,
    priority = 1000,
    config = function()
        require("onedark").setup({
            style = "deep",
            transparent = true,
        })
        vim.cmd.colorscheme("onedark")

        local hl = vim.api.nvim_set_hl
        hl(0, "@method.call", { link = "Function" })
        hl(0, "@method", { link = "Function" })
        hl(0, "@function.method.call", { link = "Function" })
        hl(0, "@function.method", { link = "Function" })
        hl(0, "@property", { fg = "#e06c75" })
        hl(0, "@parameter", { fg = "#e5c07b" })
        hl(0, "@field", { fg = "#61afef" })

        hl(0, "Normal", { bg = "NONE", ctermbg = "NONE" })
        hl(0, "NormalNC", { bg = "NONE", ctermbg = "NONE" })
        hl(0, "NormalFloat", { bg = "NONE", ctermbg = "NONE" })
        hl(0, "FloatBorder", { bg = "NONE", fg = "#3b4261" })
        hl(0, "FloatTitle", { bg = "NONE", fg = "#82aaff", bold = true })
        hl(0, "SignColumn", { bg = "NONE", ctermbg = "NONE" })
        hl(0, "EndOfBuffer", { bg = "NONE", ctermbg = "NONE" })
        hl(0, "Pmenu", { bg = "NONE" })
        hl(0, "PmenuSel", { bg = "#2a2d42" })
        hl(0, "PmenuBorder", { bg = "NONE", fg = "#3b4261" })
        hl(0, "WinSeparator", { fg = "#3b4261" })
        hl(0, "StatusLine", { bg = "NONE", ctermbg = "NONE" })
        hl(0, "StatusLineNC", { bg = "NONE", ctermbg = "NONE" })
        hl(0, "WinBar", { bg = "NONE" })
        hl(0, "WinBarNC", { bg = "NONE" })
        hl(0, "TabLine", { bg = "NONE" })
        hl(0, "TabLineFill", { bg = "NONE" })
        hl(0, "TabLineSel", { bg = "#2a2d42" })
        hl(0, "ColorColumn", { bg = "NONE" })
        hl(0, "CursorLine", { bg = "NONE" })
        hl(0, "CursorColumn", { bg = "NONE" })
        hl(0, "NeoTreeNormal", { bg = "NONE" })
        hl(0, "NeoTreeNormalNC", { bg = "NONE" })
        hl(0, "NeoTreeFloatTitle", { bg = "NONE", fg = "#82aaff", bold = true })
        hl(0, "NeoTreeEndOfBuffer", { bg = "NONE" })
        hl(0, "NeoTreeWinSeparator", { bg = "NONE" })
        hl(0, "NeoTreeRootName", { bg = "NONE" })
        hl(0, "NeoTreeFileName", { bg = "NONE" })
        hl(0, "NeoTreeDirectoryName", { bg = "NONE" })
        hl(0, "NeoTreeDirectoryIcon", { bg = "NONE" })
        hl(0, "NeoTreeFloatBorder", { bg = "NONE" })
        hl(0, "TelescopeNormal", { bg = "NONE" })
        hl(0, "TelescopeBorder", { bg = "NONE", fg = "#3b4261" })
        hl(0, "TelescopePromptNormal", { bg = "NONE" })
        hl(0, "TelescopePromptBorder", { bg = "NONE", fg = "#3b4261" })
        hl(0, "TelescopeResultsNormal", { bg = "NONE" })
        hl(0, "TelescopeResultsBorder", { bg = "NONE", fg = "#3b4261" })
        hl(0, "TelescopePreviewNormal", { bg = "NONE" })
        hl(0, "TelescopePreviewBorder", { bg = "NONE", fg = "#3b4261" })
        hl(0, "TelescopeSelection", { bg = "#2a2d42" })
        hl(0, "TelescopeSelectionCaret", { bg = "#2a2d42", fg = "#82aaff" })

        local function set_italic(name)
            local existing = vim.api.nvim_get_hl(0, { name = name })
            local opts = { italic = true }
            if existing.fg then opts.fg = string.format("#%06x", existing.fg) end
            if existing.bg then opts.bg = string.format("#%06x", existing.bg) end
            if existing.sp then opts.sp = string.format("#%06x", existing.sp) end
            if existing.bold then opts.bold = true end
            if existing.underline then opts.underline = true end
            hl(0, name, opts)
        end

        set_italic("Keyword")
        set_italic("Conditional")
        set_italic("Repeat")
        set_italic("Statement")
        set_italic("Include")
        set_italic("Exception")
        set_italic("StorageClass")
        set_italic("Structure")
        set_italic("@keyword")
        set_italic("@keyword.function")
        set_italic("@keyword.return")
        set_italic("@keyword.operator")
        set_italic("@keyword.modifier")
        set_italic("@keyword.import")
        set_italic("@keyword.type")
        set_italic("@keyword.exception")
        set_italic("@keyword.coroutine")
    end,
}

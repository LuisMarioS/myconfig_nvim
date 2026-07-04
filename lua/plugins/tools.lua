return {
    -- Conform (formatting)
    {
        "stevearc/conform.nvim",
        event = "BufWritePre",
        keys = {
            { "<leader>cf", function() require("conform").format({ async = true }) end, desc = "Formatear buffer" },
        },
        opts = {
            formatters_by_ft = {
                python = { "ruff_fix", "ruff_format" },
                javascript = { "prettier" },
                typescript = { "prettier" },
                html = { "prettier" },
                css = { "prettier" },
                json = { "prettier" },
                yaml = { "prettier" },
                markdown = { "prettier" },
                lua = { "stylua" },
                c = { "clang_format" },
                cpp = { "clang_format" },
                sh = { "shfmt" },
                bash = { "shfmt" },
            },
            format_on_save = {
                timeout_ms = 500,
            },
            formatters = {
                ruff_fix = { prepend_args = { "--fix" } },
                ruff_format = { prepend_args = { "--indent-width", "4" } },
                shfmt = { prepend_args = { "-i", "4", "-ci" } },
                clang_format = { prepend_args = { "--style={IndentWidth: 4, ColumnLimit: 120}" } },
                stylua = { prepend_args = { "--indent-width", "4", "--column-width", "120" } },
                prettier = { prepend_args = { "--tab-width", "4", "--use-tabs", "false" } },
            },
        },
    },

    -- Nvim Lint
    {
        "mfussenegger/nvim-lint",
        event = { "BufReadPre", "BufNewFile" },
        config = function()
            local lint = require("lint")

            lint.linters_by_ft = {
                python = { "ruff" },
                javascript = { "eslint_d" },
                typescript = { "eslint_d" },
                sh = { "shellcheck" },
                bash = { "shellcheck" },
            }

            local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })
            vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
                group = lint_augroup,
                callback = function()
                    local ft = vim.bo.filetype
                    local linters = lint.linters_by_ft[ft]
                    if not linters then return end
                    for _, linter in ipairs(linters) do
                        local cmd = lint.linters[linter] and lint.linters[linter].cmd
                        if cmd and vim.fn.executable(cmd) ~= 1 then return end
                    end
                    lint.try_lint()
                end,
            })
        end,
    },

    -- Flash (motion/jump)
    {
        "folke/flash.nvim",
        event = "VeryLazy",
        opts = {},
        keys = {
            { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash jump" },
            { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash treesitter" },
            { "<leader>sr", mode = "n", function() require("flash").treesitter_search() end, desc = "Flash treesitter search" },
            { "<c-s>", mode = { "c" }, function() require("flash").toggle() end, desc = "Toggle Flash search" },
        },
    },

    -- Trouble
    {
        "folke/trouble.nvim",
        cmd = { "Trouble", "TroubleToggle" },
        dependencies = { "nvim-tree/nvim-web-devicons" },
        keys = {
            { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Diagnósticos (Trouble)" },
            { "<leader>xd", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Diagnósticos del buffer" },
            { "<leader>xq", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix (Trouble)" },
            { "<leader>xl", "<cmd>Trouble loclist toggle<cr>", desc = "Location list (Trouble)" },
            { "<leader>xr", "<cmd>Trouble lsp toggle<cr>", desc = "LSP references (Trouble)" },
        },
        opts = {
            use_diagnostic_signs = true,
        },
    },

    -- Copilot
    {
        "github/copilot.vim",
        event = { "InsertEnter", "CmdlineEnter" },
        cmd = { "Copilot" },
        config = function()
            vim.g.copilot_no_tab_map = true
            vim.g.copilot_assume_mapped = true
            vim.g.copilot_tab_fallback = ""
            vim.g.copilot_filetypes = {
                TelescopePrompt = false,
                DressingInput = false,
            }

            vim.keymap.set("i", "<C-j>", 'copilot#Accept("<CR>")', {
                expr = true,
                replace_keycodes = false,
                desc = "Copilot accept",
            })
            vim.keymap.set("i", "<C-]>", "<Plug>(copilot-next)", { desc = "Copilot next" })
            vim.keymap.set("i", "<C-k>", "<Plug>(copilot-previous)", { desc = "Copilot prev" })
            vim.keymap.set("i", "<C-l>", "<Plug>(copilot-dismiss)", { desc = "Copilot dismiss" })
        end,
    },

    -- TreeSJ (split/join blocks)
    {
        "Wansmer/treesj",
        keys = {
            { "<leader>mj", function() require("treesj").toggle() end, desc = "Toggle bloque (join/split)" },
            { "<leader>ms", function() require("treesj").split() end, desc = "Split bloque" },
            { "<leader>mf", function() require("treesj").focus() end, desc = "Join focused" },
        },
        dependencies = { "nvim-treesitter/nvim-treesitter" },
        opts = {
            use_default_keymaps = false,
            max_join_length = 150,
        },
    },
}

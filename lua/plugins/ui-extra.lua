return {
    -- Which-Key
    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        opts = {
            plugins = { spelling = { enabled = true } },
            win = { border = "rounded" },
            layout = { spacing = 4, align = "left" },
            spec = {
                { "<leader>h", group = "Git hunks" },
                { "<leader>g", group = "Git" },
                { "<leader>f", group = "Find/Telescope" },
                { "<leader>b", group = "Buffer" },
                { "<leader>t", group = "Telescope" },
                { "<leader>r", group = "Rename" },
                { "<leader>c", group = "Code" },
                { "<leader>d", group = "Diagnostics" },
                { "<leader>s", group = "Search/Session" },
                { "<leader>n", group = "Notifications" },
                { "<leader>m", group = "Mason/TreeSJ" },
                { "<leader>x", group = "Trouble" },
                { "<leader>j", group = "Copilot" },
                { "z", group = "Fold" },
                { "[", group = "Previous" },
                { "]", group = "Next" },
                { "g", group = "Go" },
            },
        },
        config = function(_, opts)
            require("which-key").setup(opts)
        end,
    },

    -- Noice
    {
        "folke/noice.nvim",
        event = "VeryLazy",
        dependencies = {
            "MunifTanjim/nui.nvim",
        },
        keys = {
            { "<leader>nd", "<cmd>Noice dismiss<cr>", desc = "Dismiss notificación" },
            { "<leader>nh", "<cmd>Noice history<cr>", desc = "Historial de notificaciones" },
            { "<leader>nl", "<cmd>Noice last<cr>", desc = "Última notificación" },
        },
        opts = {
            cmdline = {
                view = "cmdline",
                format = {
                    cmdline = { icon = "  " },
                    search_down = { icon = "  " },
                    search_up = { icon = "  " },
                    filter = { icon = "  " },
                    lua = { icon = "  " },
                    help = { icon = "  " },
                },
            },
            messages = {
                view = "notify",
                view_error = "notify",
                view_warn = "notify",
                view_history = "notify",
                view_search = "virtualtext",
            },
            popupmenu = {
                enabled = true,
                backend = "nui",
            },
            lsp = {
                progress = {
                    enabled = false,
                },
                override = {
                    ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
                    ["vim.lsp.util.stylize_markdown"] = true,
                    ["cmp.entry.get_documentation"] = true,
                },
            },
            presets = {
                bottom_search = true,
                command_palette = true,
                long_message_to_split = true,
                lsp_doc_border = true,
            },
        },
    },

    -- Nvim Notify
    {
        "rcarriga/nvim-notify",
        event = "VeryLazy",
        opts = {
            timeout = 3000,
            max_height = function() return math.floor(vim.o.lines * 0.75) end,
            max_width = function() return math.floor(vim.o.columns * 0.75) end,
            background_colour = "#000000",
            stages = "fade",
            render = "compact",
            top_down = true,
            icons = {
                ERROR = "",
                WARN  = "",
                INFO  = "",
                DEBUG = "",
                TRACE = "",
            },
        },
        config = function(_, opts)
            local notify = require("notify")
            notify.setup(opts)
            vim.notify = notify
        end,
    },
}

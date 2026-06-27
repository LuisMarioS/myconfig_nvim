return {
    -- Bufferline
    {
        "akinsho/bufferline.nvim",
        version = "*",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        opts = {
            options = {
                diagnostics = "nvim_lsp",
                offsets = {
                    {
                        filetype = "neo-tree",
                        text = "Explorador",
                        highlight = "Directory",
                        separator = true,
                    },
                },
            },
        },
    },

    -- Lualine
    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            require("lualine").setup({
                options = {
                    theme = "onedark",
                },
                sections = {
                    lualine_c = {
                        { "filename", path = 1 },
                        { "diagnostics" },
                    },
                    lualine_x = {
                        {
                            function()
                                local clients = vim.lsp.get_clients({ bufnr = 0 })
                                if #clients == 0 then
                                    return ""
                                end
                                local seen = {}
                                local names = {}
                                for _, client in ipairs(clients) do
                                    if not seen[client.name] then
                                        seen[client.name] = true
                                        table.insert(names, client.name)
                                    end
                                end
                                return table.concat(names, " ")
                            end,
                            icon = "",
                        },
                        { "progress" },
                        { "location" },
                    },
                },
                inactive_sections = {
                    lualine_c = {
                        { "filename", path = 1 },
                    },
                },
            })
        end,
    },

    -- Telescope
    {
        "nvim-telescope/telescope.nvim",
        branch = "master",
        dependencies = {
            "nvim-lua/plenary.nvim",
            { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
            "nvim-telescope/telescope-symbols.nvim",
        },
        cmd = "Telescope",
        keys = {
            { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Buscar archivos" },
            { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Buscar en contenido" },
            { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Buscar buffers" },
            { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Buscar ayuda" },
            { "<leader>fr", "<cmd>Telescope oldfiles<cr>", desc = "Archivos recientes" },
            { "<leader>fd", "<cmd>Telescope diagnostics<cr>", desc = "Diagnósticos" },
            { "<leader>fs", "<cmd>Telescope lsp_document_symbols<cr>", desc = "Símbolos del documento" },
            { "<leader>gc", "<cmd>Telescope git_commits<cr>", desc = "Commits de git" },
            { "<leader>gs", "<cmd>Telescope git_status<cr>", desc = "Estado de git" },
            { "<leader>fsy", "<cmd>Telescope symbols<cr>", desc = "Símbolos/emoji" },
        },
        config = function()
            local telescope = require("telescope")
            local actions = require("telescope.actions")

            local border_chars = {
                prompt = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
                results = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
                preview = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
            }

            telescope.setup({
                defaults = {
                    prompt_prefix = "   ",
                    selection_caret = "  ",
                    entry_prefix = "  ",
                    initial_mode = "insert",
                    layout_strategy = "horizontal",
                    layout_config = {
                        horizontal = {
                            prompt_position = "top",
                            preview_width = 0.55,
                            results_width = 0.8,
                        },
                        width = 0.87,
                        height = 0.80,
                        preview_cutoff = 120,
                    },
                    file_ignore_patterns = { "node_modules", "%.git/", "target/", "%.lock" },
                    sorting_strategy = "ascending",
                    scroll_strategy = "cycle",
                    path_display = { "truncate" },
                    winblend = 0,
                    borderchars = border_chars,
                    color_devicons = true,
                    set_env = { ["COLORTERM"] = "truecolor" },
                    mappings = {
                        i = {
                            ["<C-j>"] = actions.move_selection_next,
                            ["<C-k>"] = actions.move_selection_previous,
                            ["<C-n>"] = actions.move_selection_next,
                            ["<C-p>"] = actions.move_selection_previous,
                            ["<C-q>"] = actions.send_selected_to_qflist + actions.open_qflist,
                            ["<C-l>"] = actions.send_to_loclist + actions.open_loclist,
                            ["<C-x>"] = actions.select_horizontal,
                            ["<C-v>"] = actions.select_vertical,
                            ["<C-t>"] = actions.select_tab,
                            ["<Tab>"] = actions.toggle_selection + actions.move_selection_worse,
                            ["<S-Tab>"] = actions.toggle_selection + actions.move_selection_better,
                            ["<CR>"] = actions.select_default + actions.center,
                            ["<C-u>"] = actions.preview_scrolling_up,
                            ["<C-d>"] = actions.preview_scrolling_down,
                            ["<PageUp>"] = actions.results_scrolling_up,
                            ["<PageDown>"] = actions.results_scrolling_down,
                            ["<C-f>"] = actions.preview_scrolling_down,
                            ["<C-b>"] = actions.preview_scrolling_up,
                            ["<esc>"] = actions.close,
                            ["<C-c>"] = actions.close,
                        },
                        n = {
                            ["<esc>"] = actions.close,
                            ["<CR>"] = actions.select_default,
                            ["<C-x>"] = actions.select_horizontal,
                            ["<C-v>"] = actions.select_vertical,
                            ["<C-t>"] = actions.select_tab,
                            ["<Tab>"] = actions.toggle_selection + actions.move_selection_worse,
                            ["<S-Tab>"] = actions.toggle_selection + actions.move_selection_better,
                            ["j"] = actions.move_selection_next,
                            ["k"] = actions.move_selection_previous,
                            ["H"] = actions.move_to_top,
                            ["M"] = actions.move_to_middle,
                            ["L"] = actions.move_to_bottom,
                            ["<Down>"] = actions.move_selection_next,
                            ["<Up>"] = actions.move_selection_previous,
                            ["gg"] = actions.move_to_top,
                            ["G"] = actions.move_to_bottom,
                            ["<C-u>"] = actions.preview_scrolling_up,
                            ["<C-d>"] = actions.preview_scrolling_down,
                            ["<PageUp>"] = actions.results_scrolling_up,
                            ["<PageDown>"] = actions.results_scrolling_down,
                            ["q"] = actions.close,
                            ["<C-q>"] = actions.send_selected_to_qflist + actions.open_qflist,
                            ["<C-l>"] = actions.send_to_loclist + actions.open_loclist,
                            ["?"] = actions.which_key,
                        },
                    },
                },
                pickers = {
                    find_files = {
                        theme = "dropdown",
                        previewer = false,
                        layout_config = {
                            width = 0.6,
                            height = 0.5,
                        },
                        borderchars = {
                            prompt = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
                            results = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
                            preview = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
                        },
                        mappings = {
                            i = { ["<CR>"] = actions.select_default },
                        },
                    },
                    live_grep = {
                        theme = "dropdown",
                        previewer = true,
                        layout_config = {
                            width = 0.7,
                            height = 0.6,
                        },
                    },
                    buffers = {
                        theme = "dropdown",
                        previewer = false,
                        initial_mode = "normal",
                        layout_config = {
                            width = 0.6,
                            height = 0.4,
                        },
                        borderchars = {
                            prompt = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
                            results = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
                            preview = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
                        },
                        mappings = {
                            n = {
                                ["dd"] = actions.delete_buffer,
                                ["<CR>"] = actions.select_default,
                            },
                        },
                        sort_mru = true,
                        ignore_current_buffer = true,
                    },
                    oldfiles = {
                        theme = "dropdown",
                        previewer = false,
                        layout_config = {
                            width = 0.6,
                            height = 0.5,
                        },
                    },
                    help_tags = {
                        theme = "dropdown",
                        layout_config = {
                            width = 0.65,
                            height = 0.55,
                        },
                    },
                    git_commits = {
                        layout_config = {
                            horizontal = {
                                preview_width = 0.6,
                            },
                        },
                    },
                    lsp_document_symbols = {
                        theme = "dropdown",
                        layout_config = {
                            width = 0.6,
                            height = 0.5,
                        },
                    },
                    diagnostics = {
                        theme = "dropdown",
                        layout_config = {
                            width = 0.65,
                            height = 0.5,
                        },
                    },
                },
                extensions = {
                    fzf = {
                        fuzzy = true,
                        override_generic_sorter = true,
                        override_file_sorter = true,
                        case_mode = "smart_case",
                    },
                },
            })

            pcall(telescope.load_extension, "fzf")
        end,
    },
}

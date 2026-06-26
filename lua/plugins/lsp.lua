return {
    {
        "neovim/nvim-lspconfig",
        lazy = false,
        dependencies = {
            "j-hui/fidget.nvim",
            {
                "williamboman/mason.nvim",
                cmd = { "Mason", "MasonInstall", "MasonUninstall", "MasonUpdate" },
                keys = {
                    { "<leader>m", function() require("mason-picker").mason_telescope() end, desc = "Instalador de paquetes" },
                    { "<leader>ml", "<cmd>MasonLog<cr>", desc = "Mason log" },
                },
                opts = {
                    ui = {
                        border = "rounded",
                        icons = {
                            package_installed = "✓",
                            package_pending = "➜",
                            package_uninstalled = "✗",
                        },
                        keymaps = {
                            toggle_package_expand = "<CR>",
                            install_package = "i",
                            update_package = "u",
                            check_package_version = "c",
                            update_all_packages = "U",
                            check_outdated_packages = "C",
                            uninstall_package = "X",
                            cancel_install_package = "<C-c>",
                        },
                    },
                },
                config = function(_, opts)
                    require("mason").setup(opts)
                    vim.api.nvim_create_autocmd("FileType", {
                        pattern = "mason",
                        callback = function(args)
                            vim.keymap.set("n", "<C-f>", function()
                                require("mason-picker").mason_telescope()
                            end, { buffer = args.buf, desc = "Buscar paquetes (Telescope)" })
                        end,
                    })
                end,
            },
            {
                "williamboman/mason-lspconfig.nvim",
                opts = {
                    ensure_installed = {
                        "lua_ls", "clangd", "pyright",
                    },
                    automatic_enable = false,
                },
            },
        },
        config = function()
            local capabilities = require("cmp_nvim_lsp").default_capabilities()
            require("lspconfig")

            require("fidget").setup({
                progress = {
                    display = {
                        progress_icon = { pattern = "dots", period = 1 },
                    },
                },
                notification = {
                    window = {
                        winblend = 0,
                        border = "rounded",
                    },
                },
            })

            vim.diagnostic.config({
                signs = {
                    text = {
                        [vim.diagnostic.severity.ERROR] = "",
                        [vim.diagnostic.severity.WARN]  = "",
                        [vim.diagnostic.severity.HINT]  = "󰌵",
                        [vim.diagnostic.severity.INFO]  = "",
                    },
                    numhl = {
                        [vim.diagnostic.severity.ERROR] = "DiagnosticSignError",
                        [vim.diagnostic.severity.WARN]  = "DiagnosticSignWarn",
                        [vim.diagnostic.severity.HINT]  = "DiagnosticSignHint",
                        [vim.diagnostic.severity.INFO]  = "DiagnosticSignInfo",
                    },
                },
                virtual_text = { prefix = "●", spacing = 4 },
                float = { border = "rounded", source = "always" },
                underline = true,
                update_in_insert = false,
                severity_sort = true,
            })

            local hl = vim.api.nvim_set_hl
            hl(0, "DiagnosticSignError", { fg = "#e06c75", bold = true })
            hl(0, "DiagnosticSignWarn", { fg = "#e5c07b", bold = true })
            hl(0, "DiagnosticSignHint", { fg = "#61afef", bold = true })
            hl(0, "DiagnosticSignInfo", { fg = "#56b6c2", bold = true })
            hl(0, "DiagnosticVirtualTextError", { fg = "#e06c75" })
            hl(0, "DiagnosticVirtualTextWarn", { fg = "#e5c07b" })
            hl(0, "DiagnosticVirtualTextHint", { fg = "#61afef" })
            hl(0, "DiagnosticVirtualTextInfo", { fg = "#56b6c2" })

            local function root_dir(patterns)
                return function(bufnr, on_dir)
                    local fname = vim.api.nvim_buf_get_name(bufnr)
                    local root = require("lspconfig").util.root_pattern(unpack(patterns))(fname)
                        or vim.fn.fnamemodify(fname, ":p:h")
                    on_dir(root)
                end
            end

            vim.lsp.config("clangd", {
                cmd = { "clangd", "--header-insertion=never" },
                filetypes = { "c", "cpp", "objc", "objcpp", "cuda" },
                root_dir = root_dir({ "compile_commands.json", "compile_flags.txt", ".clangd", ".git" }),
                capabilities = capabilities,
            })
            vim.lsp.config("pyright", {
                cmd = { "pyright-langserver", "--stdio" },
                filetypes = { "python" },
                root_dir = root_dir({ "pyproject.toml", "setup.py", "setup.cfg", "requirements.txt", ".git" }),
                capabilities = capabilities,
            })
            vim.lsp.config("lua_ls", {
                cmd = { "lua-language-server" },
                filetypes = { "lua" },
                root_dir = root_dir({ ".luarc.json", ".luarc.jsonc", ".luacheckrc", ".stylua.toml", "selene.toml", ".git" }),
                capabilities = capabilities,
                settings = {
                    Lua = {
                        runtime = { version = "LuaJIT" },
                        workspace = {
                            checkThirdParty = false,
                            library = vim.api.nvim_get_runtime_file("", true),
                        },
                        telemetry = { enable = false },
                        format = { enabled = false },
                        diagnostics = {
                            globals = { "vim" },
                        },
                    },
                },
            })
            vim.lsp.enable({ "clangd", "pyright", "lua_ls" })

            -- Deshabilitar formato del LSP (conform se encarga con 4 espacios)
            vim.api.nvim_create_autocmd("LspAttach", {
                group = vim.api.nvim_create_augroup("LspNoFormatting", { clear = true }),
                callback = function(args)
                    local client = vim.lsp.get_clients({ id = args.data.client_id })[1]
                    if client then
                        client.server_capabilities.documentFormattingProvider = false
                        client.server_capabilities.documentRangeFormattingProvider = false
                    end
                end,
            })

            -- Keymaps LSP (solo se activan cuando hay buffer con LSP)
            vim.api.nvim_create_autocmd("LspAttach", {
                group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
                callback = function(event)
                    local opts = function(desc)
                        return { buffer = event.buf, desc = desc }
                    end
                    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts("Ir a definición"))
                    vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts("Ir a declaración"))
                    vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts("Ir a implementación"))
                    vim.keymap.set("n", "gr", "<cmd>Trouble lsp_references toggle<cr>", opts("Referencias"))
                    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts("Hover"))
                    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts("Renombrar"))
                    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts("Acción de código"))
                    vim.keymap.set("n", "[d", function() vim.diagnostic.jump({ count = -1, float = true }) end, opts("Diagnóstico anterior"))
                    vim.keymap.set("n", "]d", function() vim.diagnostic.jump({ count = 1, float = true }) end, opts("Siguiente diagnóstico"))
                    vim.keymap.set("n", "<leader>dl", vim.diagnostic.open_float, opts("Diagnóstico en línea"))
                    vim.keymap.set("n", "<leader>df", function()
                        local enabled = vim.diagnostic.is_enabled({ bufnr = event.buf })
                        if enabled then
                            vim.diagnostic.disable(event.buf)
                        else
                            vim.diagnostic.enable(event.buf)
                        end
                    end, opts("Toggle diagnósticos"))
                end,
            })
        end,
    },
}

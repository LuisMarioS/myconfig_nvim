return {
    -- Gitsigns
    {
        "lewis6991/gitsigns.nvim",
        event = { "BufReadPre", "BufNewFile" },
        opts = {
            signs = {
                add          = { text = "│" },
                change       = { text = "│" },
                delete       = { text = "_" },
                topdelete    = { text = "‾" },
                changedelete = { text = "~" },
                untracked    = { text = "┆" },
            },
            signs_staged = {
                add          = { text = "│" },
                change       = { text = "│" },
                delete       = { text = "_" },
                topdelete    = { text = "‾" },
                changedelete = { text = "~" },
                untracked    = { text = "┆" },
            },
            on_attach = function(bufnr)
                local gs = package.loaded.gitsigns
                local map = function(mode, l, r, desc)
                    vim.keymap.set(mode, l, r, { buffer = bufnr, desc = "Git: " .. desc })
                end

                -- Navegación de hunks
                map("n", "]h", gs.next_hunk, "Siguiente hunk")
                map("n", "[h", gs.prev_hunk, "Hunk anterior")

                -- Acciones de hunks
                map("n", "<leader>hs", gs.stage_hunk, "Stage hunk")
                map("n", "<leader>hr", gs.reset_hunk, "Reset hunk")
                map("v", "<leader>hs", function() gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, "Stage selección")
                map("v", "<leader>hr", function() gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, "Reset selección")
                map("n", "<leader>hS", gs.stage_buffer, "Stage buffer")
                map("n", "<leader>hu", gs.undo_stage_hunk, "Undo stage hunk")
                map("n", "<leader>hR", gs.reset_buffer, "Reset buffer")

                -- Blame
                map("n", "<leader>hb", function() gs.blame_line({ full = true }) end, "Blame línea")
                map("n", "<leader>hd", gs.diffthis, "Diff contra index")
                map("n", "<leader>hD", function() gs.diffthis("~") end, "Diff contra último commit")

                -- Preview
                map("n", "<leader>hp", gs.preview_hunk, "Preview hunk")
                map("n", "<leader>hi", gs.toggle_linehl, "Toggle line highlight")
                map("n", "<leader>hn", gs.toggle_numhl, "Toggle num highlight")
            end,
        },
    },

    -- Diffview
    {
        "sindrets/diffview.nvim",
        cmd = { "DiffviewOpen", "DiffviewFileHistory", "DiffviewClose" },
        keys = {
            { "<leader>gd", "<cmd>DiffviewOpen<cr>", desc = "Abrir diffview" },
            { "<leader>gh", "<cmd>DiffviewFileHistory %<cr>", desc = "Historial del archivo" },
            { "<leader>gH", "<cmd>DiffviewFileHistory<cr>", desc = "Historial completo" },
            { "<leader>gq", "<cmd>DiffviewClose<cr>", desc = "Cerrar diffview" },
        },
        opts = {
            enhanced_diff_hl = true,
            use_icons = true,
            view = {
                merge_tool = { layout = "diff3_mixed" },
            },
            keymaps = {
                disable_defaults = false,
                view = {
                    { "n", "q", "<cmd>DiffviewClose<cr>", { desc = "Cerrar" } },
                },
            },
        },
    },

    -- Git Blame
    {
        "f-person/git-blame.nvim",
        event = "BufReadPost",
        opts = {
            enabled = false,
            message_template = "  <author> • <date> • <summary>",
            date_format = "%d/%m/%Y %H:%M",
            virtual_text_column = 80,
            delay = 200,
            max_summary_width = 50,
        },
        keys = {
            { "<leader>gbt", "<cmd>GitBlameToggle<cr>", desc = "Toggle blame" },
            { "<leader>gbc", "<cmd>GitBlameCopyCommit<cr>", desc = "Copiar commit" },
            { "<leader>gbs", "<cmd>GitBlameCopySHA<cr>", desc = "Copiar SHA" },
        },
    },
}

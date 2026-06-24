local map = vim.keymap.set

-- Guardar y salir
map("n", "<C-s>", "<cmd>w<cr>", { desc = "Guardar" })
map("i", "<C-s>", "<esc><cmd>w<cr>a", { desc = "Guardar y volver a insertar" })
map("n", "<C-q>", "<cmd>q<cr>", { desc = "Salir" })

-- Mover líneas visualmente
map("v", "J", ":m '>+1<cr>gv=gv", { desc = "Mover línea abajo" })
map("v", "K", ":m '<-2<cr>gv=gv", { desc = "Mover línea arriba" })

-- Scroll centrado
map("n", "<C-d>", "<C-d>zz", { desc = "Scroll abajo centrado" })
map("n", "<C-u>", "<C-u>zz", { desc = "Scroll arriba centrado" })

-- Búsqueda centrada
map("n", "n", "nzzzv", { desc = "Siguiente resultado centrado" })
map("n", "N", "Nzzzv", { desc = "Resultado anterior centrado" })

-- Limpiar búsqueda
map("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Limpiar búsqueda" })

-- Buffer navigation
map("n", "<S-h>", "<cmd>BufferLineCyclePrev<cr>", { desc = "Buffer anterior" })
map("n", "<S-l>", "<cmd>BufferLineCycleNext<cr>", { desc = "Buffer siguiente" })
map("n", "<leader>bp", "<cmd>BufferLineTogglePin<cr>", { desc = "Pin buffer" })
map("n", "<leader>bo", "<cmd>BufferLineCloseOthers<cr>", { desc = "Cerrar otros buffers" })

-- Mejor indentación en visual
map("v", "<", "<gv", { desc = "Indentar menos (mantener selección)" })
map("v", ">", ">gv", { desc = "Indentar más (mantener selección)" })

-- Folds
map("n", "+", "zo", { desc = "Abrir fold" })
map("n", "-", "zc", { desc = "Cerrar fold" })
map("n", "=", "zR", { desc = "Abrir todos los folds" })
map("n", "_", "zM", { desc = "Cerrar todos los folds" })
map("v", "+", function()
    vim.cmd("setlocal foldmethod=manual")
    vim.cmd("normal! zf")
end, { desc = "Crear fold de selección" })
map("v", "-", "zd", { desc = "Eliminar fold (sin borrar código)" })

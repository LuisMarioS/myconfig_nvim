vim.g.mapleader = " "

require "opciones"
require "keymaps"

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath "data" .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
    vim.fn.system {
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath,
    }
end
vim.opt.rtp:prepend(lazypath)

-- Auto-descubre todos los archivos en lua/plugins/*.lua
require("lazy").setup("plugins", {
    change_detection = { notify = false },
})

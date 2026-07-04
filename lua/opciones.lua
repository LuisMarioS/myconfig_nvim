local opt = vim.opt

-- Tabs
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.smartindent = true

-- UI
opt.termguicolors = true
opt.number = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.wrap = false
opt.splitright = true
opt.splitbelow = true
opt.showmode = false
opt.pumheight = 10
opt.foldcolumn = "0"
opt.mouse = "a"
opt.fillchars:append({ foldopen = "▾", foldclose = "▸", foldsep = "│", fold = " ", diff = "╱" })

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true

-- Files
opt.undofile = true
opt.backup = false
opt.writebackup = false
opt.swapfile = false
opt.fileencoding = "utf-8"

-- Performance
opt.updatetime = 250
opt.timeoutlen = 300

-- Clipboard
opt.clipboard = "unnamedplus"

-- Find (ex path)
opt.path:remove("/usr/include")
opt.path:append("/usr/include/**")
opt.path:append(vim.fn.stdpath("data") .. "/lazy/**")

-- PATH for npm global binaries
local home = vim.fn.expand("~")
if not vim.tbl_contains(vim.split(vim.env.PATH or "", ":"), home .. "/.npm-global/bin") then
    vim.env.PATH = home .. "/.npm-global/bin:" .. (vim.env.PATH or "")
end

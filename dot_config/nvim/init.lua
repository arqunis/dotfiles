-- Set the leader key to a space.
vim.g.mapleader = " "

---- Syntax highlighting
vim.cmd.syntax("on")

---- Absolute line numbering
vim.opt.number = true

---- Disable netrw
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

---- Plugins (via the builtin package manager)
vim.pack.add({
    "https://github.com/sheerun/vim-polyglot",

    "https://github.com/itchyny/lightline.vim",
    { src = "https://github.com/dracula/vim", name = "dracula" },

    "https://github.com/nvim-tree/nvim-web-devicons",
    "https://github.com/nvim-tree/nvim-tree.lua",
})

---- Theme.
vim.opt.background = "dark"

vim.opt.termguicolors = true

vim.cmd.colorscheme("dracula")
vim.g.lightline = { colorscheme = "dracula" }

---- Tree
require("nvim-tree").setup()

vim.keymap.set('n', '<leader>e', '<cmd>NvimTreeToggle<CR>', { desc = 'Toggle nvim-tree' })

---- Altering defaults

-- Do not show the current mode. The theme already does it for us.
vim.opt.showmode = false

-- Always show the statusline.
vim.opt.laststatus = 2

-- Split windows in a sane way, new window on the bottom vertically and right
-- horizontally.
vim.opt.splitbelow = true
vim.opt.splitright = true

-- Leave a 3 character margin whenever scrolling vertically or horizontally.
vim.opt.scrolloff = 3
vim.opt.sidescroll = 3

-- Display a ruler to keep track of the number of characters in a line.
vim.opt.ruler = true
vim.opt.colorcolumn = "80"

-- Write spaces instead of tabs, which are equal to four columns.
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.softtabstop = -1

-- Remove autoindents and newlines when backspacing.
vim.opt.backspace = { "indent", "eol", "start" }

-- Keep the undo history across editing sessions.
vim.opt.undofile = true

-- Highlight text when searching
vim.opt.incsearch = true
vim.opt.showmatch = true
vim.opt.hlsearch = true

-- Search is case-insensitive, unless the pattern contains an upper case
-- letter.
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Clear the highlighting
vim.keymap.set("n", "\\", ":noh<cr>")

-- Allow resizing windows with the mouse
vim.opt.mouse = "a"

vim.opt.cmdheight = 1

vim.opt.shortmess:append("c")
vim.opt.signcolumn = "yes"

---- Autocommands

-- Strip trailing whitespace on save, except in Markdown, where two trailing
-- spaces mean a line break. lockmarks keeps the cursor and jumplist intact.
vim.api.nvim_create_autocmd("BufWritePre", {
    callback = function(ev)
        if vim.bo[ev.buf].filetype == "markdown" then
            return
        end
        vim.cmd("lockmarks %s/\\s\\+$//e")
    end,
})

---- Keybindings

-- Disable Ex mode
vim.keymap.set("n", "Q", "<Nop>")

-- Disable :find-manpage. When adding an LSP server, drop this mapping and
-- bind K to vim.lsp.buf.hover instead.
vim.keymap.set("n", "K", "<Nop>")

function InsertTabWrapper()
    if vim.fn.pumvisible() == 1 then
        return "<c-n>"
    end

    local col = vim.api.nvim_win_get_cursor(0)[2]
    local before = vim.api.nvim_get_current_line():sub(1, col)

    if before:match("[%w_]$") then
        return "<c-n>"
    else
        return "<tab>"
    end
end

-- Utilise builtin autocompletion
vim.keymap.set("i", "<tab>", InsertTabWrapper, { expr = true })

-- Show the completion menu even with one match, and never pre-select it.
vim.opt.completeopt = { "menuone", "noselect" }

-- Split vertically using <c-w>n
vim.keymap.set("n", "<c-w>n", "<c-w>s")
vim.keymap.set("n", "<c-w><c-n>", "<c-w>s")

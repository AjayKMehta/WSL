local o = vim.o
local opt = vim.opt

o.laststatus = 3
o.showmode = false
o.splitkeep = "screen"

o.clipboard = "unnamedplus"
o.cursorline = true
o.cursorlineopt = "number"

-- Indenting
o.expandtab = true
o.shiftwidth = 2
o.smartindent = true
o.tabstop = 2
o.softtabstop = 2
o.autoindent = true

-- 0.13: vim.o now accepts table-style values directly
o.fillchars = { eob = " " }
o.ignorecase = true
o.smartcase = true

-- Numbers
o.number = true
o.relativenumber = false
o.numberwidth = 2
o.ruler = false

-- Disable nvim intro
opt.shortmess:append("sI")

-- https://nanotipsforvim.prose.sh/change-vims-window-title
o.title = true
o.titlelen = 0

-- https://github.com/johanvx/nvim-config/commit/6e117eb10bfd9a109f998ee8cf3f28b559a23e4c#diff-4d7eb50f84b3feefd05e927bd6992f250653dc4f22645fb93d21035f1d17c492R54
o.guifont = "DejaVuSansM Nerd Font"

o.colorcolumn = "80"
o.mouse = "a"

-- https://github.com/carderne/dotfiles/blob/381bc0bdfed96a5ea82b57c89517d2769dc33952/.config/nvim/init.lua#L124-L191

o.hlsearch = true
o.undodir = vim.fn.stdpath("cache") .. "/undo"

o.updatetime = 100

-- Highlight trailing characters
o.listchars = {
    tab = "▸ ",
    trail = "·",
}
o.list = true

o.wrap = true
o.cursorcolumn = true

o.scrolloff = 5

o.termguicolors = true

o.signcolumn = "yes"
o.splitbelow = true
o.splitright = true
o.timeoutlen = 400
o.undofile = true

-- Go to previous/next line with h,l,left,right at line boundaries
opt.whichwrap:append("<>[]hl")

vim.g.loaded_node_provider = 0
vim.g.loaded_python3_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0


-- https://www.reddit.com/r/neovim/comments/1c0bemk/using_ripgrep_as_grepprg_to_search_in_the_current/
o.grepprg = "rg --vimgrep"
o.grepformat = "%f:%l:%c:%m"

-- Hanging indent when word-wrap
-- https://www.reddit.com/r/neovim/comments/1d7sugh/comment/l71gilt
o.breakindentopt = "list:-1"
o.breakindent = true

-- Native spelling functionality
o.spelllang = "en_us"
o.spell = true
opt.dictionary:append("/usr/share/dict/words")

-- Experimental UI2: floating cmdline and messages
o.cmdheight = 0
require("vim._core.ui2").enable({
    enable = true,
    msg = {
        targets = {
            [""] = "msg",
            empty = "cmd",
            bufwrite = "msg",
            confirm = "cmd",
            emsg = "pager",
            echo = "msg",
            echomsg = "msg",
            echoerr = "pager",
            completion = "cmd",
            list_cmd = "pager",
            lua_error = "pager",
            lua_print = "msg",
            progress = "pager",
            rpc_error = "pager",
            quickfix = "msg",
            search_cmd = "cmd",
            search_count = "cmd",
            shell_cmd = "pager",
            shell_err = "pager",
            shell_out = "pager",
            shell_ret = "msg",
            undo = "msg",
            verbose = "pager",
            wildlist = "cmd",
            wmsg = "msg",
            typed_cmd = "cmd",
        },
    },
})

o.messagesopt = "maxheight:50,wait:1500,history:5000"

o.autoread = true

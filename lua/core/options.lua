local opt = vim.opt
local global = vim.g

global.editorconfig = true

-- improve find
opt.path:append("**")
opt.wildmenu = true

-- netrw configuration
global.netrw_banner = 0
global.netrw_winsize = 30
global.netrw_localcopydircmd = "cp -r"
global.netrw_localrmdir = "rm -r"
vim.cmd("hi! link netrwMarkFile Search")

-- line numbers
opt.number = true
opt.relativenumber = true

-- tabs and indentations
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.autoindent = true

opt.list = true
opt.listchars = {
  lead = "·",
  tab = "⇾ ",
  trail = "·",
}
opt.foldenable = false

-- line wrapping
opt.wrap = false

-- search settings
opt.smartcase = true
opt.ignorecase = false

-- cursorline
opt.cursorline = true

-- appearance: follow the OS light/dark preference at startup.
-- theme-watch pushes live changes into running instances via --remote-expr.
local function os_background()
  -- Match the terminal theme (tmux @theme, driven by prefix+T). Fallback dark.
  local ok, out = pcall(vim.fn.system, { "tmux", "show-option", "-gqv", "@theme" })
  if ok and type(out) == "string" and out:match("light") then
    return "light"
  end
  return "dark"
end
opt.termguicolors = true
opt.background = os_background()
opt.signcolumn = "yes"
opt.scrolloff = 15
opt.updatetime = 250 -- CursorHold delay; drives current-line diagnostics

-- spellcheck
opt.spelllang = "en_us"
opt.spell = false

-- backspace
opt.backspace = "indent,eol,start" -- allow backspace on indent, end of line or insert mode start position

--split windows
opt.splitbelow = true
opt.splitright = true

-- backup and undo
opt.backup = false
opt.undodir = vim.fn.stdpath("data") .. "/undodir"
opt.undofile = true
opt.swapfile = false

-- generic
if vim.loop.os_uname().sysname == "Linux" then
  global.shell = "/usr/bin/zsh"
elseif vim.loop.os_uname().sysname == "Darwin" then
  global.shell = "/bin/zsh"
end

opt.winborder = 'rounded'

-- native completion (0.12), replaces blink.cmp
opt.autocomplete = true
opt.complete = { '.', 'w', 'b', 'u', 'o', 'F' }
opt.completeopt = { 'menuone', 'noselect', 'popup', 'fuzzy' }
opt.pumborder = 'rounded'
opt.pummaxwidth = 60

opt.autoread = true -- automatically reload files when they change
HOME_DIR = os.getenv("HOME")
--global.python3_host_prog = HOME_DIR .. "/.config/nvim/nvim-venv/bin/python"

global.loaded_ruby_provider = 0
global.loaded_perl_provider = 0
global.loaded_python3_provider = 0

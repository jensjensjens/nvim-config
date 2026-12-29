-----------------------------------------
-- Entry point for loading all modules --
-----------------------------------------
-- [[ Leader ]]
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- [[ Plugins: vim.pack ]]
-- Every file under lua/plugins/ returns { spec = <vim.pack.add spec>, config = fn, ft? }.
-- Specs are pinned to a commit SHA, so an update is always a deliberate
-- `vim.pack.update()` + reviewed diff in nvim-pack-lock.json, never a moving tag.
--
-- vim.pack.add() puts every plugin's code on the runtimepath immediately
-- (there's no lazy *code* loading here, unlike lazy.nvim) — that's fine for
-- security (a loaded-but-uncalled plugin isn't meaningfully "safer"), but a
-- plugin with a heavy config()/setup() is still worth deferring for startup
-- time. Give such a plugin an `ft` field to defer its config() to FileType.
local plugin_modules = {}
for name, kind in vim.fs.dir(vim.fn.stdpath("config") .. "/lua/plugins") do
  if kind == "file" and name:match("%.lua$") then
    table.insert(plugin_modules, require("plugins." .. name:gsub("%.lua$", "")))
  end
end

vim.pack.add(vim.tbl_map(function(p)
  return p.spec
end, plugin_modules))

for _, p in ipairs(plugin_modules) do
  if not p.config then
    -- no config() needed
  elseif p.ft then
    vim.api.nvim_create_autocmd("FileType", {
      pattern = p.ft,
      once = true,
      callback = p.config,
    })
  else
    p.config()
  end
end

-- Load the core modules --
require("filetype")
require("core.options")
require("core.secrets")
require("core.keymaps")
require("core.lsp")
require('vim._core.ui2').enable({})

vim.opt.showtabline = 0
vim.opt.colorcolumn = "80"
vim.cmd("colorscheme vscode")
vim.cmd("highlight LineNr term=bold cterm=bold ctermfg=2 guifg=White")

vim.opt.guicursor = {
  'n-v-c:block-Cursor/lCursor-blinkwait500-blinkon100-blinkoff100',
  'i-ci:ver25-Cursor/lCursor-blinkwait500-blinkon100-blinkoff100',
  'r:hor50-Cursor/lCursor-blinkwait100-blinkon100-blinkoff100'
}

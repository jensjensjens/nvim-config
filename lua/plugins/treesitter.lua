-- Explicit, pinned parser set. No more auto-install-on-FileType: opening an
-- unfamiliar filetype should never trigger an unreviewed clone + compile.
-- Add a language here deliberately, then re-source/run :lua require('nvim-treesitter').install(...).
local PARSERS = {
  "bash", "c", "diff", "dockerfile", "git_config", "gitcommit", "hcl", "helm",
  "html", "ini", "json", "lua", "markdown", "markdown_inline", "powershell",
  "python", "query", "regex", "ruby", "terraform", "tmux", "toml", "vim",
  "vimdoc", "yaml",
}

return {
  spec = {
    src = "https://github.com/nvim-treesitter/nvim-treesitter",
    version = "4916d6592ede8c07973490d9322f187e07dfefac",
  },
  config = function()
    -- Register custom powershell parser, built from a local checkout under your control.
    local parsers = require("nvim-treesitter.parsers")
    parsers.powershell = {
      install_info = {
        url = "~/code/other/tree-sitter-powershell",
        files = { "src/parser.c", "src/scanner.c" },
        branch = "main",
        generate_requires_npm = false,
        requires_generate_from_grammar = false,
      },
      filetype = "ps1",
    }

    local installed = require("nvim-treesitter.config").get_installed()
    local missing = vim.iter(PARSERS):filter(function(p)
      return not vim.list_contains(installed, p)
    end):totable()
    if #missing > 0 then
      require("nvim-treesitter.install").install(missing)
    end

    -- Re-install the pinned set whenever nvim-treesitter itself is updated via
    -- `vim.pack.update()`, so parser compatibility tracks the reviewed update.
    vim.api.nvim_create_autocmd("PackChanged", {
      callback = function(ev)
        if ev.data.spec.name == "nvim-treesitter" and ev.data.kind == "update" then
          require("nvim-treesitter.install").update(PARSERS)
        end
      end,
    })

    vim.api.nvim_create_autocmd("FileType", {
      callback = function()
        -- Enable highlighting (pcall in case the filetype has no parser in PARSERS)
        pcall(vim.treesitter.start)

        vim.opt_local.foldmethod = "expr"
        vim.opt_local.foldexpr = "v:lua.vim.treesitter.foldexpr()"
        vim.opt_local.foldlevel = 3
      end,
    })
  end,
}

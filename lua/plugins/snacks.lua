-- rg/fd exclude globs previously set (but never applied — see plan notes) on
-- telescope.nvim; carried over here so they finally take effect.
local EXCLUDE = { ".git", "venv", ".venv", "obj", "bin" }

return {
  spec = {
    src = "https://github.com/folke/snacks.nvim",
    version = "ad9ede6a9cddf16cedbd31b8932d6dcdee9b716e",
  },
  config = function()
    require("snacks").setup({
      bigfile = {},
      gh = {},
      picker = {
        sources = {
          gh_pr = {},
          files = { hidden = true, exclude = EXCLUDE },
          grep = { hidden = true, exclude = EXCLUDE },
        },
      },
      scratch = {},
    })

    local map = vim.keymap.set
    local picker = function(source, opts)
      return function()
        require("snacks").picker[source](opts)
      end
    end

    map("n", "<leader>?", picker("recent"), { desc = "[?] Find recently opened files" })
    map("n", "<leader><space>", picker("buffers"), { desc = "[ ] Find existing buffers" })

    map("n", "<leader>u", picker("undo"), { desc = "[U]ndo tree" })

    map("n", "<leader>gf", picker("git_files"), { desc = "Search [G]it [F]iles" })
    map("n", "<leader>gb", picker("git_branches"), { desc = "Search [G]it [B]ranches" })
    map("n", "<leader>gc", picker("git_log"), { desc = "Search [G]it [C]ommits" })

    map("n", "<leader>ss", picker("spelling"), { desc = "[S]pell [S]uggest" })

    map("n", "<leader>sw", picker("grep_word"), { desc = "[S]earch current [W]ord" })
    map("n", "<leader>sf", picker("files"), { desc = "[S]earch [F]iles" })
    map("n", "<leader>sg", picker("grep"), { desc = "[S]earch by [G]rep" })
    map("n", "<leader>sh", picker("help"), { desc = "[S]earch [H]elp" })

    map("n", "<leader>sm", picker("keymaps"), { desc = "[S]earch [M]aps" })

    map("n", "<leader>ld", picker("diagnostics"), { desc = "Show [L]sp [D]iagnostics" })
    map("n", "<leader>li", picker("lsp_implementations"), { desc = "Show [L]sp [I]mplementations" })
    map("n", "<leader>lr", picker("lsp_references"), { desc = "Show [L]sp [R]eferences" })

    map("n", "<leader>gp", function()
      require("snacks").picker.gh_pr()
    end, { desc = "[G]itHub [P]ull Requests (open)" })
    map("n", "<leader>gP", function()
      require("snacks").picker.gh_pr({ state = "all" })
    end, { desc = "[G]itHub [P]ull Requests (all)" })
    map("n", "<leader>.", function()
      require("snacks").scratch()
    end, { desc = "Toggle Scratch Buffer" })
    map("n", "<leader>S", function()
      require("snacks").scratch.select()
    end, { desc = "Select Scratch Buffer" })
  end,
}

return {
  spec = {
    src = "https://github.com/MagicDuck/grug-far.nvim",
    version = "21604255d0e8f9968322f61f2b6c09e5efe1285a",
  },
  config = function()
    require("grug-far").setup({
      helpLine = {
        enabled = false,
      },
      showCompactInputs = true,
      showInputsTopPadding = false,
      showInputsBottomPadding = false,
    })
    vim.keymap.set("n", "<leader>sr", "<CMD>GrugFar<CR>", { desc = "[S]earch and [R]eplace" })
  end,
}

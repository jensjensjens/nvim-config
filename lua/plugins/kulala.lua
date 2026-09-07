return {
  spec = {
    src = "https://github.com/mistweaverco/kulala.nvim",
    version = "6656c9d332735ca6a27725e0fb45a1715c4372d9",
  },
  -- kulala's require chain is heavyweight (pulls in vim.lsp, vim.treesitter,
  -- its own oauth/graphql/formatter modules); defer setup() to when it's
  -- actually needed instead of paying for it on every startup.
  ft = { "http", "rest" },
  config = function()
    require("kulala").setup({
      global_keymaps = false,
      global_keymaps_prefix = "<leader>R",
      kulala_keymaps_prefix = "",
    })
  end,
}

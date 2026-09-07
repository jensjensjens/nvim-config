return {
  spec = {
    src = "https://github.com/MeanderingProgrammer/render-markdown.nvim",
    version = "0fd43fb4b1f073931c4b481f5f3b7cea3749e190",
  },
  config = function()
    require("render-markdown").setup({
      latex = { enabled = false },
    })
  end,
}

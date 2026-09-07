return {
  spec = {
    src = "https://github.com/stevearc/oil.nvim",
    version = "0fcc83805ad11cf714a949c98c605ed717e0b83e",
  },
  config = function()
    require("oil").setup({
      default_file_explorer = true,
      delete_to_trash = true,
      skip_confirm_for_simple_edits = true,
      view_options = {
        natural_order = true,
        show_hidden = true,
        lsp_rename_autosave = false,
        experimental_watch_for_changes = true,
      },
    })
    vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })
  end,
}

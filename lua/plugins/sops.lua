return {
  spec = {
    src = "https://github.com/lucidph3nx/nvim-sops",
    -- Pinned to the commit actually installed under lazy.nvim, verified against
    -- `git log -1` on disk. The old spec pinned a different SHA
    -- (cb2209562d00ef8c6c88bdec836d9edb8fbb96ef) that lazy.nvim never enforced
    -- because `change_detection = { enabled = false }` silently let it drift.
    version = "1791eec21e78c9736ae504f02712a2f509c69b2c",
  },
  config = function()
    -- plugin/nvim_sops.vim self-initializes (setup{} + :SopsEncrypt/:SopsDecrypt)
    -- as soon as it's on the runtimepath; only the keymaps are ours to add.
    vim.keymap.set("n", "<leader>ef", vim.cmd.SopsEncrypt, { desc = "[E]ncrypt [F]ile" })
    vim.keymap.set("n", "<leader>df", vim.cmd.SopsDecrypt, { desc = "[D]ecrypt [F]ile" })
  end,
}

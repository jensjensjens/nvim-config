-- Never persist undo history for secrets: undo files keep the decrypted text
-- in plaintext after the file itself has been encrypted again.
local NAMES = { "secret", "credential", "htpasswd", "%.env$", "^env$", "%.pem$", "%.key$", "auth%.yaml$" }

local function is_secret(buf)
  local path = vim.api.nvim_buf_get_name(buf)
  -- `sops <file>` edits a decrypted copy in <tmpdir>/<digits>/<file>
  if path:match("^/tmp/%d+/") then
    return true
  end
  local name = vim.fs.basename(path):lower()
  for _, pattern in ipairs(NAMES) do
    if name:match(pattern) then
      return true
    end
  end
  for _, line in ipairs(vim.api.nvim_buf_get_lines(buf, 0, -1, false)) do
    if line:find("ENC[AES256_GCM", 1, true) then
      return true
    end
  end
  return false
end

-- Only ever switched off, so a buffer stays protected after it is decrypted.
vim.api.nvim_create_autocmd({ "BufNewFile", "BufReadPost", "BufWritePre" }, {
  group = vim.api.nvim_create_augroup("SecretsNoUndofile", { clear = true }),
  callback = function(ev)
    if vim.bo[ev.buf].undofile and is_secret(ev.buf) then
      vim.bo[ev.buf].undofile = false
    end
  end,
})

-- Helm: templates inside a chart, helmfiles and *.gotmpl (replaces vim-helm).
local function is_helm(path)
  local chart_root = path:match("^(.-)/templates/")
  if chart_root and vim.uv.fs_stat(chart_root .. "/Chart.yaml") then
    return true
  end
  return vim.fs.basename(path):match("^helmfile.*%.ya?ml$") ~= nil
end

local function yaml(path, bufnr)
  if is_helm(path) then
    return "helm"
  end
  if vim.fs.basename(path):match("^values.*%.yaml$") then
    return "yaml.helm-values"
  end
  -- Read first 50 lines to check for CloudFormation marker
  for _, line in ipairs(vim.api.nvim_buf_get_lines(bufnr, 0, 50, false)) do
    if line:match("AWSTemplateFormatVersion") then
      return "yaml.cloudformation"
    end
  end
  return "yaml"
end

local function helm_or_nil(path)
  return is_helm(path) and "helm" or nil
end

vim.filetype.add({
  extension = {
    log = "log",
    gotmpl = "helm",
  },
  pattern = {
    [".*%.yaml"] = yaml,
    [".*%.yml"] = yaml,
    [".*/templates/.*%.tpl"] = helm_or_nil,
    [".*/templates/.*%.txt"] = helm_or_nil,
  },
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = "helm",
  callback = function()
    vim.bo.commentstring = "{{/* %s */}}"
  end,
})

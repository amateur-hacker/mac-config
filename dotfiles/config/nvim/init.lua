_G.Utils = require("utils")

-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

vim.lsp.config("blood", {
  cmd = { "blood", "lsp" },
  filetypes = { "blood" },
  root_dir = function(bufnr, on_dir)
    local name = vim.api.nvim_buf_get_name(bufnr)
    local root = vim.fs.root(name, "workspace.blood") or vim.fs.root(name, "package.blood") or vim.fs.root(name, ".git")
    if root then
      on_dir(root)
    end
  end,
})
vim.lsp.enable("blood")

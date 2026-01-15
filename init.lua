require("config.lazy")

vim.opt.wrap = true

-- vim.api.nvim_create_autocmd("BufWritePre", {
--   callback = function()
--     vim.lsp.buf.format()
--   end,
-- })

vim.opt.cindent = true
vim.opt.smartindent = true
vim.opt.autoindent = true

vim.opt.tabstop = 4 -- number of visual spaces per TAB
vim.opt.softtabstop = 4 -- number of spacesin tab when editing
vim.opt.shiftwidth = 4 -- insert 4 spaces on a tab
vim.opt.expandtab = true -- tabs are spaces, mainly because of python
require("lazy").setup({
  "stevearc/conform.nvim",
  opts = {
    formatters_by_ft = {
      lua = { "stylua" },
    },
    format_on_save = {
      enabled = true,
    },
  },
})

vim.cmd("filetype plugin indent on")

require("telescope").load_extension("remote-sshfs")
require("remote-nvim").setup()

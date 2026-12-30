vim.opt.rtp:prepend(vim.fn.expand("~/.config/nvim/plugins/nvimpager/"))

require("nvimpager")

vim.g.nvimpager_maps = false
vim.g.nvimpager_git_colors = false
vim.g.nvimpager_follow = false
vim.g.nvimpager_follow_interval = 500

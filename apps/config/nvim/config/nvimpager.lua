vim.opt.rtp:prepend(vim.fn.expand("~/.config/nvim/plugins/nvimpager/"))

require("nvimpager")

nvimpager.maps = false
nvimpager.git_colors = false
nvimpager.follow = false
nvimpager.follow_interval = 500

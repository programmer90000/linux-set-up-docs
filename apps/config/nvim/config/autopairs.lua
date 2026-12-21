vim.opt.rtp:prepend(vim.fn.expand("~/.config/nvim/plugins/autopairs/"))

require("nvim-autopairs").setup({
    enabled = function(bufnr) return true end,
    disable_filetype = { "TelescopePrompt", "spectre_panel" },
    disable_in_macro = true,
    disable_in_visualblock = false,
    disable_in_replace_mode = true,
    enable_abbr = false,
    break_undo = true,
    
    ignored_next_char = [=[[%w%%%'%[%"%.%`%$]]=],
    enable_moveright = true,
    enable_afterquote = true,
    enable_check_bracket_line = true,
    enable_bracket_in_quote = true,
    map_cr = true,
    map_bs = true,
    map_c_h = false,
    map_c_w = false,
})

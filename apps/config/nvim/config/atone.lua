vim.opt.rtp:prepend(vim.fn.expand("~/.config/nvim/plugins/atone/"))

require("atone").setup({
    layout = {
        direction = "left",
        scope = "tabpage",
        width = "adaptive",
    },
    diff_cur_node = {
        enabled = true,
        split_percent = 0.3,
        width = "adaptive",
        treesitter = true,
        inline_diff = true,
    },
    auto_attach = {
        enabled = true,
        excluded_ft = { "oil" },
    },
    marks = {
        persist = true,
        persist_path = vim.fn.stdpath("data") .. "/atone_marks.json",
        finders = { "fzf-lua", "telescope", "builtin" },
    },
    keymaps = {
        tree = {
            quit = {},
            next_node = {},
            pre_node = {},
            jump_to_G = {},
            jump_to_gg = {},
            undo_to = {},
            set_mark = {},
            delete_mark = {},
            delete_all_marks = {},
            goto_mark = {},
            mark_picker = {},
            help = {},
            undo = {},
            redo = {},
            set_sticky_ref = {},
            float_diff = {},
        },
        auto_diff = {
            quit = {},
            help = {},
            undo = {},
            redo = {},
            float_diff = {},
        },
        help = {
            quit_help = {},
        },
    },
    diff_float = {
        width = 0.8,
        height = 0.8,
        --- close the centred diff float when it loses focus.
        autoclose = true,
    },
    ui = {
        border = "single",
        compact = true,
        branch_symbols = "auto",
        node_label = {
            custom = false,
            formatter = function(ctx)
                return string.format(
                    "[%d] %s %s%s",
                    ctx.seq,
                    ctx.h_time,
                    ctx.bookmark or "",
                    ctx.is_sticky_ref and " [=]" or ""
                )
            end,
            extmark_opts = { strict = false },
        },
    },
})

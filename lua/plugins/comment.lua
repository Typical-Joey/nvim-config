return {
    'numToStr/Comment.nvim',
    opt = {},
    config = function()
        local commentsApi = require 'Comment.api'

        -- In normal mode: toggle comment for the current line
        vim.keymap.set('n', '<C-_>', function()
            commentsApi.toggle.linewise.current()
        end, { desc = 'Ctrl + / to comment line' })

        -- In visual mode: toggle comment for selected block
        vim.keymap.set('x', '<C-_>', function()
            local esc = vim.api.nvim_replace_termcodes('<ESC>', true, false, true)
            vim.api.nvim_feedkeys(esc, 'nx', false)
            require('Comment.api').toggle.linewise(vim.fn.visualmode())
        end, { desc = 'Ctrl + / Toggle comment for block' })
    end,
}

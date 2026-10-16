return {
    {
        "sainnhe/everforest",
        config = function()
            local os_name = vim.loop.os_uname().sysname
            local alacritty = vim.fn.getenv("ALACRITTY_WINDOW_ID")
            if (os_name ~= "Darwin" or (alacritty ~= vim.NIL and alacritty ~= "")) then
                vim.cmd([[
                    let g:everforest_better_performance = 1
                    let g:everforest_enable_italic = 1
                    let g:everforest_transparent_background = 1
                    set termguicolors
                    colorscheme everforest
                ]])
            end
        end,
    }
}

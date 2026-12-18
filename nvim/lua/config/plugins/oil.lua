-- Potentially checkout out canola.nvim as maintained replacement for oil functionality
return {
    {
        'stevearc/oil.nvim',
        keys = { "-" },
        config = function()
            require("oil").setup({
                default_file_explorer = true,
                view_options = {
                    show_hidden = true,
                },
                delete_to_trash = true,
                keymaps = {
                    ["q"] = "actions.close",
                    ["<leader>m"] = function()
                                        local fname = os.date("%d-%m-%Y-")..os.time()..".md"
                                        vim.cmd("norm! o"..fname.."")
                                    end,
                },
            })

            vim.keymap.set("n", "-", "<cmd>Oil<CR>")
        end,
    }
}

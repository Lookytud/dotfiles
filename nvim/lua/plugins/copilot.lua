return {
    { "github/copilot.vim" },
    {
        "CopilotC-Nvim/CopilotChat.nvim",
        dependencies = {
            { "nvim-lua/plenary.nvim" },
        },
        build = "make tiktoken",
        opts = {},
        config = function(_, opts)
            require("CopilotChat").setup(opts)

            -- Map <Tab> only in CopilotChat buffer to accept the suggestion
            vim.api.nvim_create_autocmd("FileType", {
                pattern = "copilot-chat",
                callback = function()
                    vim.keymap.set("i", "<S-Tab>", 'copilot#Accept("<S-Tab>")', {
                        buffer = true,
                        expr = true,
                        replace_keycodes = false,
                        silent = true,
                    })
                end,
            })
        end,
    },
}

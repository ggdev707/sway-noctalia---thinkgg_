
-- =========================================
-- THINKGG — NEOVIM
-- =========================================

-- LEADER
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- GENERAL
vim.opt.termguicolors = true
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.signcolumn = "yes"
vim.opt.mouse = "a"

-- TRANSPARENCY
vim.api.nvim_create_autocmd("ColorScheme", {
    callback = function()
        vim.api.nvim_set_hl(0, "Normal", { bg = "NONE" })
        vim.api.nvim_set_hl(0, "NormalNC", { bg = "NONE" })
        vim.api.nvim_set_hl(0, "SignColumn", { bg = "NONE" })
        vim.api.nvim_set_hl(0, "EndOfBuffer", { bg = "NONE" })
        vim.api.nvim_set_hl(0, "LineNr", { bg = "NONE" })
        vim.api.nvim_set_hl(0, "CursorLine", { bg = "NONE" })
    end,
})

vim.cmd.colorscheme("default")

-- LAZY.NVIM
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({

    -- NEO-TREE
    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",

        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-tree/nvim-web-devicons",
            "MunifTanjim/nui.nvim",
        },

        lazy = true,
        cmd = "Neotree",

        config = function()
            require("nvim-web-devicons").setup({
                color_icons = false,
            })

            require("neo-tree").setup({
                close_if_last_window = true,

                filesystem = {
                    bind_to_cwd = true,
                    cwd_target = {
                        sidebar = "tab",
                        current = "window",
                    },
                },

                default_component_configs = {
                    icon = {
                        folder_closed = "▸",
                        folder_open = "▾",
                        folder_empty = "▹",
                    },
                },

                window = {
                    position = "left",
                    width = 28,
                },
            })
        end,
    },

    -- BUFFERLINE
    {
        "akinsho/bufferline.nvim",
        version = "*",

        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },

        event = "VeryLazy",

        opts = {
            options = {
                mode = "buffers",
                separator_style = "thin",
                always_show_bufferline = true,
                show_buffer_close_icons = false,
                show_close_icon = false,
                diagnostics = false,
            },
        },
    },

})

-- KEYMAPS

-- FILE EXPLORER
vim.keymap.set("n", "<leader>e", "<cmd>Neotree toggle<CR>", {
    desc = "Toggle file explorer",
})

-- BUFFER NAVIGATION
vim.keymap.set("n", "<Tab>", "<cmd>BufferLineCycleNext<CR>", {
    desc = "Next buffer",
})

vim.keymap.set("n", "<S-Tab>", "<cmd>BufferLineCyclePrev<CR>", {
    desc = "Previous buffer",
})

-- CLOSE CURRENT BUFFER
vim.keymap.set("n", "<leader>x", "<cmd>bdelete<CR>", {
    desc = "Close current buffer",
})


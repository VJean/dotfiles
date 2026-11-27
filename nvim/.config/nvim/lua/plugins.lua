-- Setting up the lazy.nvim package manager
-- https://github.com/folke/lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable", -- latest stable release
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

-- Setting up plugins with lazy.nvim
require("lazy").setup({
    {
        'nvim-telescope/telescope.nvim',
        version = "*",
        dependencies = { 'nvim-lua/plenary.nvim' }
    },
    {
        "nvim-tree/nvim-tree.lua",
        version = "*",
        lazy = false,
        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },
        opts = {},
    },
    {
        "catppuccin/nvim", name = "catppuccin", priority = 1000,
        opts = {
            flavour = "mocha",
            transparent_background = true,
            dim_inactive = {
                enabled = true,
            },
            auto_integrations = true,
        },
    },
    {
        "christoomey/vim-tmux-navigator",
        cmd = {
            "TmuxNavigateLeft",
            "TmuxNavigateDown",
            "TmuxNavigateUp",
            "TmuxNavigateRight",
            "TmuxNavigatePrevious",
        },
        keys = {
            { "<c-h>", "<cmd><C-U>TmuxNavigateLeft<cr>" },
            { "<c-j>", "<cmd><C-U>TmuxNavigateDown<cr>" },
            { "<c-k>", "<cmd><C-U>TmuxNavigateUp<cr>" },
            { "<c-l>", "<cmd><C-U>TmuxNavigateRight<cr>" },
            { "<c-\\>", "<cmd><C-U>TmuxNavigatePrevious<cr>" },
        },
    },
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        lazy = false,
        build = ":TSUpdate",
    },
    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        opts = {
            -- your configuration comes here
            -- or leave it empty to use the default settings
            -- refer to the configuration section below
        },
        keys = {
            {
                "<leader>?",
                function()
                    require("which-key").show({ global = false })
                end,
                desc = "Buffer Local Keymaps (which-key)",
            },
        },
    },
    { "mason-org/mason.nvim", opts = {} },
    {
        "mason-org/mason-lspconfig.nvim",
        opts = {
            ensure_installed = {
                "lua_ls",
                "pyright",
            },
        },
    },
    { "neovim/nvim-lspconfig" },
    {
        "folke/trouble.nvim",
        opts = {},
        cmd = "Trouble",
        -- TODO add keys={} from https://github.com/folke/trouble.nvim#lazynvim
    },
    {
        'saghen/blink.cmp',
        -- optional: provides snippets for the snippet source
        dependencies = { 'rafamadriz/friendly-snippets' },

        -- use a release tag to download pre-built binaries
        version = '1.*',

        ---@module 'blink.cmp'
        ---@type blink.cmp.Config
        opts = {
            -- 'default' (recommended) for mappings similar to built-in completions (C-y to accept)
            -- 'super-tab' for mappings similar to vscode (tab to accept)
            -- 'enter' for enter to accept
            -- 'none' for no mappings
            --
            -- All presets have the following mappings:
            -- C-space: Open menu or open docs if already open
            -- C-n/C-p or Up/Down: Select next/previous item
            -- C-e: Hide menu
            -- C-k: Toggle signature help (if signature.enabled = true)
            --
            -- See :h blink-cmp-config-keymap for defining your own keymap
            keymap = {
                preset = 'default',
                ['<C-space>'] = {},
                ['<C-b>'] = { 'show', 'show_documentation', 'hide_documentation' },
            },

            appearance = {
                -- 'mono' (default) for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
                -- Adjusts spacing to ensure icons are aligned
                nerd_font_variant = 'mono'
            },

            -- Only show the documentation popup when manually triggered
            completion = {
                documentation = { auto_show = false },
                menu = {
                    -- don't auto-open the completion menu in prose filetypes
                    auto_show = function(ctx, items)
                        return not vim.tbl_contains(
                            { 'markdown', 'mdx', 'text', 'gitcommit' },
                            vim.bo[ctx.bufnr].filetype
                        )
                    end,
                },
            },

            -- Default list of enabled providers defined so that you can extend it
            -- elsewhere in your config, without redefining it, due to `opts_extend`
            sources = {
                default = { 'lsp', 'path', 'snippets', 'buffer' },
            },

            -- (Default) Rust fuzzy matcher for typo resistance and significantly better performance
            -- You may use a lua implementation instead by using `implementation = "lua"` or fallback to the lua implementation,
            -- when the Rust fuzzy matcher is not available, by using `implementation = "prefer_rust"`
            --
            -- See the fuzzy documentation for more information
            fuzzy = { implementation = "prefer_rust_with_warning" }
        },
        opts_extend = { "sources.default" }
    },
    { 'https://tpope.io/vim/fugitive.git' }
})

-- Telescope
local tsbuiltin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', tsbuiltin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', tsbuiltin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fs', tsbuiltin.grep_string, { desc = 'Telescope grep string' })
vim.keymap.set('n', '<leader>fb', tsbuiltin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', tsbuiltin.help_tags, { desc = 'Telescope help tags' })

-- nvim-treesitter
require("nvim-treesitter").install({"bash", "go", "helm", "python", "starlark", "yaml"})


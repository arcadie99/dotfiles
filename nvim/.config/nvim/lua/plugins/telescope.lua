return {
    {
        'nvim-telescope/telescope.nvim',
        -- Must track `master`: the 0.1.8 tag previewer calls
        -- `nvim-treesitter.parsers.ft_to_lang`, which no longer exists on
        -- nvim-treesitter `main`. Master uses `vim.treesitter` directly.
        branch = 'master',
        dependencies = {
            'nvim-lua/plenary.nvim',
            -- Native C sorter: typing stays instant on large file lists
            { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
        },
        config = function()
            local builtin = require('telescope.builtin')
            pcall(require('telescope').load_extension, 'fzf')

            -- Search the git repo of the current file (or of cwd), not a huge
            -- workspace root that holds many repos.
            local function project_files()
                local start = vim.api.nvim_buf_get_name(0)
                if start == '' then start = vim.fn.getcwd() end
                builtin.find_files({ cwd = vim.fs.root(start, '.git') or vim.fn.getcwd() })
            end
            vim.keymap.set('n', '<C-f>', project_files, { desc = 'Find files (current repo)' })
            vim.keymap.set('n', '<leader>ff', project_files, { desc = 'Find files (current repo)' })
            vim.keymap.set('n', '<leader>fF', builtin.find_files, { desc = 'Find files (cwd)' })
            -- Searchable list of every keymap (yours, plugins', Neovim defaults)
            vim.keymap.set('n', '<leader>fk', builtin.keymaps, { desc = 'Find keymaps' })
            -- Find files including gitignored and hidden ones
            vim.keymap.set('n', '<leader>fa', function()
                builtin.find_files({ no_ignore = true, hidden = true })
            end, { desc = 'Find files (include ignored)' })
            vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Grep text' })
            vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Find buffers' })
            vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Help tags' })
            vim.keymap.set('n', '<leader>fv', builtin.git_files, { desc = 'Git files' })
            vim.keymap.set('n', '<leader>vf', builtin.git_status, { desc = 'Git status (changed files)' })
        end
    },
    {
        'nvim-telescope/telescope-ui-select.nvim',
        config = function()
            require("telescope").setup {
                extensions = {
                    ["ui-select"] = {
                        require("telescope.themes").get_dropdown {
                        }

                    }
                }
            }
            require("telescope").load_extension("ui-select")
        end

    }
}

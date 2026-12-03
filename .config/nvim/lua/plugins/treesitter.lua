return { {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
        require("nvim-treesitter").install({
            "c", "lua", "vim", "vimdoc", "query", "javascript", "typescript", "tsx",
            "html", "css", "scss", "vue", "php", "php_only", "phpdoc", "json", "xml", "yaml",
            "dockerfile", "bash", "markdown", "markdown_inline", "sql", "twig", "nginx", "toml", "ini",
            "liquid",
            -- git
            "gitcommit", "git_rebase", "git_config", "gitignore", "gitattributes", "diff",
        })

        -- main doesn't turn on highlighting/indent for you
        vim.api.nvim_create_autocmd("FileType", {
            callback = function(args)
                if pcall(vim.treesitter.start, args.buf) then
                    vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                end
            end,
        })
    end,
} }

return {
    {
        "nvim-treesitter/nvim-treesitter",
        lazy = false,
        build = ":TSUpdate",
        dependencies = {
            "neovim-treesitter/treesitter-parser-registry",
        },
        config = function()
            vim.filetype.add({
                filename = {
                    ["wscript"] = "python",
                },
                pattern = {
                    ["%.gitlab%-ci%.ya?ml"] = "yaml.gitlab",
                },
                extension = {
                    dld = "ld",
                },
            })

            vim.treesitter.language.register("yaml", {
                "yaml.gitlab",
            })

            local languages = {
                "cpp",
                "lua",
                "html",
                "python",
                "yaml",
                "json",
                "csv",
                "bash",
                "markdown",
                "javascript",
                "vue",
                "cmake",
                "rst",
            }

            require("nvim-treesitter").install(languages)

            vim.api.nvim_create_autocmd("FileType", {
                pattern = "*",
                callback = function(args)
                    local lang = vim.treesitter.language.get_lang(args.match)

                    if lang and pcall(vim.treesitter.start, args.buf, lang) then
                        vim.bo[args.buf].indentexpr =
                        "v:lua.require'nvim-treesitter'.indentexpr()"

                        vim.wo.foldmethod = "expr"
                        vim.wo.foldexpr =
                        "v:lua.vim.treesitter.foldexpr()"
                    end
                end,
            })

            vim.o.foldlevel = 99
            vim.o.foldenable = false
        end,
    },

    {
        "nvim-treesitter/nvim-treesitter-context",
        event = "VeryLazy",
        opts = {
            enable = true,
            max_lines = 3,
            trim_scope = "outer",
            mode = "cursor",
            separator = nil,
        },
    },
}

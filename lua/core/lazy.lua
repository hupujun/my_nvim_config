-- 构造 lazy.nvim 的安装路径
-- vim.fn.stdpath("data") 表示返回 neovim 的数据目录，例如 win 是 ~/AppData/Local/nvim-data；linux/mac 是 ~/.local/share/nvim
-- .. 是 lua 用来拼接字符串的，
-- win 最后拼接成 ~/AppData/Local/nvim-data/lazy/lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

-- 如果 lazypath 不存在（lazy.nvim 未安装），就执行内部逻辑
if not vim.uv.fs_stat(lazypath) then
    -- 把 lazy.nvim 下载到 lazypath 目录
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath
    })
end

-- 把 lazy.nvim 加入到 neovim 的运行时路径(runtimepath)的最前面
-- 这样才能使用 require("lazy") 正确加载插件管理器
-- 此处的 : 表示 lua 中的方法调用(表示传入一个方法)
vim.opt.rtp:prepend(lazypath)

-- 加载 lazy.nvim 插件管理器，并调用 setup 函数
require("lazy").setup({
    -- 主题：Catppuccin (支持浅色和深色)
    {
        "catppuccin/nvim",
        name = "catppuccin",
        priority = 1000,
        config = function()
            require("catppuccin").setup({
                flavour = "latte", -- latte(浅色), frappe, macchiato, mocha(深色)
                transparent_background = false,
            })
            vim.cmd.colorscheme "catppuccin"
        end,
    },

    -- 额外浅色主题：Github (可选)
    {
        "projekt0n/github-nvim-theme",
        lazy = true,
        priority = 1000,
        config = function()
            require("github-theme").setup({
                options = {
                    transparent = false,
                }
            })
            -- 取消注释下面这行以使用 GitHub 浅色主题
            -- vim.cmd.colorscheme "github_light"
        end,
    },

    -- 额外浅色主题：Tokyo Night (可选)
    {
        "folke/tokyonight.nvim",
        lazy = true,
        priority = 1000,
        config = function()
            require("tokyonight").setup({
                style = "day", -- day(浅色), night, storm, moon
            })
            -- 取消注释下面这行以使用 Tokyo Night Day 浅色主题
            -- vim.cmd.colorscheme "tokyonight-day"
        end,
    },

    -- 文件树：nvim-tree
    {
        "nvim-tree/nvim-tree.lua",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            require("nvim-tree").setup({
                view = {
                    width = 30,
                },
                renderer = {
                    group_empty = true,
                },
                filters = {
                    dotfiles = false,
                },
            })
            -- 快捷键
            vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>", { desc = "切换文件树" })
            vim.keymap.set("n", "<leader>ef", ":NvimTreeFindFile<CR>", { desc = "在文件树中定位当前文件" })
        end,
    },

    -- 状态栏：lualine
    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            require("lualine").setup({
                options = {
                    theme = "catppuccin",
                    section_separators = { left = '', right = '' },    -- 禁用区段分隔符
                    component_separators = { left = '', right = '' }, -- 使用简单的竖线
                    icons_enabled = true,
                },
            })
        end,
    },

    -- 模糊查找：telescope
    {
        "nvim-telescope/telescope.nvim",
        tag = "0.1.8",
        dependencies = {
            "nvim-lua/plenary.nvim",
            { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
        },
        config = function()
            local telescope = require("telescope")
            telescope.setup({
                defaults = {
                    mappings = {
                        i = {
                            ["<C-j>"] = "move_selection_next",
                            ["<C-k>"] = "move_selection_previous",
                        },
                    },
                },
            })
            telescope.load_extension("fzf")
            
            -- 快捷键
            local builtin = require("telescope.builtin")
            vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "查找文件" })
            vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "全局搜索" })
            vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "查找缓冲区" })
            vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "查找帮助" })
            vim.keymap.set("n", "<leader>fo", builtin.oldfiles, { desc = "查找最近文件" })
        end,
    },

    -- 语法高亮：treesitter
    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        config = function()
            local has_treesitter, configs = pcall(require, "nvim-treesitter.configs")
            if has_treesitter then
                configs.setup({
                    ensure_installed = { "lua", "vim", "vimdoc", "python", "javascript", "typescript", "html", "css", "json", "bash" },
                    auto_install = true,
                    highlight = {
                        enable = true,
                    },
                    indent = {
                        enable = true,
                    },
                })
            end
        end,
    },

    -- 自动补全：nvim-cmp
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "hrsh7th/cmp-nvim-lsp",     -- LSP 补全源
            "hrsh7th/cmp-buffer",        -- 缓冲区补全源
            "hrsh7th/cmp-path",          -- 路径补全源
            "hrsh7th/cmp-cmdline",       -- 命令行补全源
            "L3MON4D3/LuaSnip",          -- 代码片段引擎
            "saadparwaiz1/cmp_luasnip",  -- 代码片段补全源
            "rafamadriz/friendly-snippets", -- 预定义代码片段
        },
        config = function()
            local cmp = require("cmp")
            local luasnip = require("luasnip")
            
            require("luasnip.loaders.from_vscode").lazy_load()
            
            cmp.setup({
                snippet = {
                    expand = function(args)
                        luasnip.lsp_expand(args.body)
                    end,
                },
                mapping = cmp.mapping.preset.insert({
                    ["<C-k>"] = cmp.mapping.select_prev_item(),
                    ["<C-j>"] = cmp.mapping.select_next_item(),
                    ["<C-b>"] = cmp.mapping.scroll_docs(-4),
                    ["<C-f>"] = cmp.mapping.scroll_docs(4),
                    ["<C-Space>"] = cmp.mapping.complete(),
                    ["<C-e>"] = cmp.mapping.abort(),
                    ["<CR>"] = cmp.mapping.confirm({ select = false }),
                    ["<Tab>"] = cmp.mapping(function(fallback)
                        if cmp.visible() then
                            cmp.select_next_item()
                        elseif luasnip.expand_or_jumpable() then
                            luasnip.expand_or_jump()
                        else
                            fallback()
                        end
                    end, { "i", "s" }),
                    ["<S-Tab>"] = cmp.mapping(function(fallback)
                        if cmp.visible() then
                            cmp.select_prev_item()
                        elseif luasnip.jumpable(-1) then
                            luasnip.jump(-1)
                        else
                            fallback()
                        end
                    end, { "i", "s" }),
                }),
                sources = cmp.config.sources({
                    { name = "nvim_lsp" },
                    { name = "luasnip" },
                    { name = "buffer" },
                    { name = "path" },
                }),
            })
        end,
    },

    -- LSP 配置：lspconfig
    {
        "neovim/nvim-lspconfig",
        dependencies = {
            "williamboman/mason.nvim",           -- LSP 安装器
            "williamboman/mason-lspconfig.nvim", -- mason 和 lspconfig 的桥梁
        },
        config = function()
            require("mason").setup({
                ui = {
                    border = "rounded",
                    icons = {
                        package_installed = "✓",
                        package_pending = "➜",
                        package_uninstalled = "✗"
                    }
                }
            })
            require("mason-lspconfig").setup({
                ensure_installed = { "lua_ls" },  -- 只自动安装 lua_ls，其他手动安装
                automatic_installation = false,    -- 禁用自动安装，避免安装失败
            })
            
            -- LSP 配置：使用 Neovim 0.11+ 的新 API 或 lspconfig 的兼容方式
            local capabilities = require("cmp_nvim_lsp").default_capabilities()

            -- 用于通用 on_attach
            local on_attach = function(client, bufnr)
                local opts = { buffer = bufnr }
                vim.keymap.set("n", "gD", vim.lsp.buf.declaration, vim.tbl_extend("force", opts, { desc = "跳转到声明" }))
                vim.keymap.set("n", "gd", vim.lsp.buf.definition, vim.tbl_extend("force", opts, { desc = "跳转到定义" }))
                vim.keymap.set("n", "K", vim.lsp.buf.hover, vim.tbl_extend("force", opts, { desc = "显示文档" }))
                vim.keymap.set("n", "gi", vim.lsp.buf.implementation, vim.tbl_extend("force", opts, { desc = "跳转到实现" }))
                vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, vim.tbl_extend("force", opts, { desc = "重命名" }))
                vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, vim.tbl_extend("force", opts, { desc = "代码操作" }))
                vim.keymap.set("n", "gr", vim.lsp.buf.references, vim.tbl_extend("force", opts, { desc = "查找引用" }))
            end

            -- 检查 Neovim 版本和可用 API
            if vim.fn.has('nvim-0.11') == 1 and vim.lsp.config then
                -- 使用 Neovim 0.11+ 的新 vim.lsp.config API
                vim.lsp.config('lua_ls', {
                    cmd = { 'lua-language-server' },
                    filetypes = { 'lua' },
                    capabilities = capabilities,
                    on_attach = on_attach,
                    settings = {
                        Lua = {
                            diagnostics = {
                                globals = { 'vim' },
                            },
                        },
                    },
                })
                vim.lsp.enable('lua_ls')

                vim.lsp.config('pyright', {
                    cmd = { 'pyright-langserver', '--stdio' },
                    filetypes = { 'python' },
                    capabilities = capabilities,
                    on_attach = on_attach,
                })
                vim.lsp.enable('pyright')

                vim.lsp.config('ts_ls', {
                    cmd = { 'typescript-language-server', '--stdio' },
                    filetypes = { 'javascript', 'javascriptreact', 'typescript', 'typescriptreact' },
                    capabilities = capabilities,
                    on_attach = on_attach,
                })
                vim.lsp.enable('ts_ls')
            else
                -- 使用 lspconfig 的 setup 方法（会发出弃用警告但仍工作）
                local has_lspconfig, lspconfig = pcall(require, "lspconfig")
                if has_lspconfig and lspconfig then
                    -- Lua
                    lspconfig.lua_ls.setup({
                        capabilities = capabilities,
                        on_attach = on_attach,
                        settings = {
                            Lua = {
                                diagnostics = {
                                    globals = { "vim" },
                                },
                            },
                        },
                    })

                    -- Python
                    lspconfig.pyright.setup({
                        capabilities = capabilities,
                        on_attach = on_attach,
                    })

                    -- TypeScript/JavaScript
                    lspconfig.ts_ls.setup({
                        capabilities = capabilities,
                        on_attach = on_attach,
                    })
                else
                    -- 回退：仅设置快捷键，依赖外部 LSP 启动
                    vim.api.nvim_create_autocmd("LspAttach", {
                        group = vim.api.nvim_create_augroup("UserLspConfig", {}),
                        callback = function(ev)
                            on_attach(nil, ev.buf)
                        end,
                    })
                end
            end
        end,
    },

    -- 代码格式化：conform
    {
        "stevearc/conform.nvim",
        event = { "BufReadPre", "BufNewFile" },
        config = function()
            require("conform").setup({
                formatters_by_ft = {
                    lua = { "stylua" },
                    python = { "isort", "black" },
                    javascript = { "prettier" },
                    typescript = { "prettier" },
                    json = { "prettier" },
                    html = { "prettier" },
                    css = { "prettier" },
                },
                format_on_save = {
                    timeout_ms = 500,
                    lsp_fallback = true,
                },
            })
            
            vim.keymap.set({ "n", "v" }, "<leader>fm", function()
                require("conform").format({
                    lsp_fallback = true,
                    async = false,
                    timeout_ms = 500,
                })
            end, { desc = "格式化代码" })
        end,
    },

    -- 注释：Comment
    {
        "numToStr/Comment.nvim",
        config = function()
            require("Comment").setup()
        end,
    },

    -- 自动括号：autopairs
    {
        "windwp/nvim-autopairs",
        event = "InsertEnter",
        config = function()
            require("nvim-autopairs").setup()
        end,
    },

    -- Git 集成：gitsigns
    {
        "lewis6991/gitsigns.nvim",
        config = function()
            require("gitsigns").setup({
                signs = {
                    add = { text = "│" },
                    change = { text = "│" },
                    delete = { text = "_" },
                    topdelete = { text = "‾" },
                    changedelete = { text = "~" },
                },
            })
        end,
    },

    -- 缓冲区管理：bufferline
    {
        "akinsho/bufferline.nvim",
        version = "*",
        dependencies = "nvim-tree/nvim-web-devicons",
        config = function()
            require("bufferline").setup({
                options = {
                    mode = "buffers",
                    offsets = {
                        {
                            filetype = "NvimTree",
                            text = "File Explorer",
                            text_align = "left",
                            separator = true,
                        },
                    },
                },
            })
            
            -- 缓冲区导航快捷键
            vim.keymap.set("n", "<Tab>", ":BufferLineCycleNext<CR>", { desc = "下一个缓冲区" })
            vim.keymap.set("n", "<S-Tab>", ":BufferLineCyclePrev<CR>", { desc = "上一个缓冲区" })
            vim.keymap.set("n", "<leader>x", ":bdelete<CR>", { desc = "关闭缓冲区" })
        end,
    },

    -- 启动页面：alpha
    {
        "goolord/alpha-nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
            local alpha = require("alpha")
            local dashboard = require("alpha.themes.dashboard")
            
            dashboard.section.header.val = {
                "                                                     ",
                "  ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗ ",
                "  ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║ ",
                "  ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║ ",
                "  ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║ ",
                "  ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║ ",
                "  ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝ ",
                "                                                     ",
            }
            
            dashboard.section.buttons.val = {
                dashboard.button("f", "  查找文件", ":Telescope find_files<CR>"),
                dashboard.button("r", "  最近文件", ":Telescope oldfiles<CR>"),
                dashboard.button("e", "  新建文件", ":ene <BAR> startinsert<CR>"),
                dashboard.button("q", "  退出", ":qa<CR>"),
            }
            
            alpha.setup(dashboard.opts)
        end,
    },

    -- 缩进线：indent-blankline
    {
        "lukas-reineke/indent-blankline.nvim",
        main = "ibl",
        config = function()
            require("ibl").setup()
        end,
    },

    -- Which-key (快捷键提示)
    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        config = function()
            require("which-key").setup({
                delay = 500,
            })
        end,
    },
}, {
    ui = {
        border = "rounded",
    },
})


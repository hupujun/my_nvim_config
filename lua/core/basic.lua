-- 基础设置
local opt = vim.opt

-- 行号
opt.number = true          -- 显示行号
opt.relativenumber = true  -- 显示相对行号

-- 缩进
opt.tabstop = 4           -- Tab 键的宽度
opt.shiftwidth = 4        -- 自动缩进的宽度
opt.expandtab = true      -- 将 Tab 转换为空格
opt.autoindent = true     -- 自动缩进

-- 搜索
opt.ignorecase = true     -- 搜索时忽略大小写
opt.smartcase = true      -- 智能大小写搜索（有大写字母时精确匹配）
opt.hlsearch = true       -- 高亮搜索结果
opt.incsearch = true      -- 增量搜索

-- 外观
opt.termguicolors = true  -- 启用真彩色
opt.signcolumn = "yes"    -- 始终显示符号列
opt.cursorline = true     -- 高亮当前行
opt.wrap = false          -- 禁止自动换行

-- 分割窗口
opt.splitright = true     -- 垂直分割窗口时在右侧打开
opt.splitbelow = true     -- 水平分割窗口时在下方打开

-- 其他
opt.mouse = "a"           -- 启用鼠标支持
opt.clipboard = "unnamedplus"  -- 使用系统剪贴板
opt.undofile = true       -- 启用持久化撤销
opt.backup = false        -- 禁用备份文件
opt.swapfile = false      -- 禁用交换文件
opt.updatetime = 300      -- 更快的更新时间
opt.timeoutlen = 500      -- 快捷键等待时间
opt.scrolloff = 8         -- 光标上下保留8行
opt.sidescrolloff = 8     -- 光标左右保留8列

-- 文件编码
opt.encoding = "utf-8"
opt.fileencoding = "utf-8"

-- 补全菜单
opt.completeopt = "menu,menuone,noselect"

-- 禁用一些内置插件
local disabled_built_ins = {
    "netrw",
    "netrwPlugin",
    "netrwSettings",
    "netrwFileHandlers",
    "gzip",
    "zip",
    "zipPlugin",
    "tar",
    "tarPlugin",
    "getscript",
    "getscriptPlugin",
    "vimball",
    "vimballPlugin",
    "2html_plugin",
    "logipat",
    "rrhelper",
    "spellfile_plugin",
    "matchit"
}

for _, plugin in pairs(disabled_built_ins) do
    vim.g["loaded_" .. plugin] = 1
end

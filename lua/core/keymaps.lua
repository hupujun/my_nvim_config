-- 快捷键映射
local keymap = vim.keymap

-- 设置 leader 键为空格
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- 基础快捷键
keymap.set("n", "<leader>w", ":w<CR>", { desc = "保存文件" })
keymap.set("n", "<leader>q", ":q<CR>", { desc = "退出" })
keymap.set("n", "<leader>Q", ":qa!<CR>", { desc = "强制退出所有" })

-- 取消搜索高亮
keymap.set("n", "<leader>nh", ":nohl<CR>", { desc = "取消搜索高亮" })

-- 窗口管理
keymap.set("n", "<leader>sv", "<C-w>v", { desc = "垂直分割窗口" })
keymap.set("n", "<leader>sh", "<C-w>s", { desc = "水平分割窗口" })
keymap.set("n", "<leader>se", "<C-w>=", { desc = "平均分割窗口" })
keymap.set("n", "<leader>sx", ":close<CR>", { desc = "关闭当前窗口" })

-- 窗口导航
keymap.set("n", "<C-h>", "<C-w>h", { desc = "跳转到左侧窗口" })
keymap.set("n", "<C-j>", "<C-w>j", { desc = "跳转到下方窗口" })
keymap.set("n", "<C-k>", "<C-w>k", { desc = "跳转到上方窗口" })
keymap.set("n", "<C-l>", "<C-w>l", { desc = "跳转到右侧窗口" })

-- 调整窗口大小
keymap.set("n", "<C-Up>", ":resize +2<CR>", { desc = "增加窗口高度" })
keymap.set("n", "<C-Down>", ":resize -2<CR>", { desc = "减少窗口高度" })
keymap.set("n", "<C-Left>", ":vertical resize -2<CR>", { desc = "减少窗口宽度" })
keymap.set("n", "<C-Right>", ":vertical resize +2<CR>", { desc = "增加窗口宽度" })

-- 标签页管理
keymap.set("n", "<leader>to", ":tabnew<CR>", { desc = "打开新标签页" })
keymap.set("n", "<leader>tx", ":tabclose<CR>", { desc = "关闭当前标签页" })
keymap.set("n", "<leader>tn", ":tabn<CR>", { desc = "下一个标签页" })
keymap.set("n", "<leader>tp", ":tabp<CR>", { desc = "上一个标签页" })

-- 移动文本
keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "向下移动选中文本" })
keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "向上移动选中文本" })

-- 保持缩进
keymap.set("v", "<", "<gv", { desc = "左缩进" })
keymap.set("v", ">", ">gv", { desc = "右缩进" })

-- 更好的粘贴（不覆盖寄存器）
keymap.set("v", "p", '"_dP', { desc = "粘贴不覆盖寄存器" })

-- 在可视模式下连续缩进
keymap.set("v", "<Tab>", ">gv", { desc = "缩进" })
keymap.set("v", "<S-Tab>", "<gv", { desc = "反缩进" })

-- 移动时居中
keymap.set("n", "<C-d>", "<C-d>zz", { desc = "向下翻页并居中" })
keymap.set("n", "<C-u>", "<C-u>zz", { desc = "向上翻页并居中" })
keymap.set("n", "n", "nzzzv", { desc = "下一个搜索结果并居中" })
keymap.set("n", "N", "Nzzzv", { desc = "上一个搜索结果并居中" })

-- 快速跳转到行首行尾
keymap.set("n", "H", "^", { desc = "跳转到行首" })
keymap.set("n", "L", "$", { desc = "跳转到行尾" })

-- 插入模式下的快速移动
keymap.set("i", "<C-h>", "<Left>", { desc = "左移" })
keymap.set("i", "<C-j>", "<Down>", { desc = "下移" })
keymap.set("i", "<C-k>", "<Up>", { desc = "上移" })
keymap.set("i", "<C-l>", "<Right>", { desc = "右移" })

-- 快速删除
keymap.set("n", "<leader>d", '"_d', { desc = "删除不保存到寄存器" })
keymap.set("v", "<leader>d", '"_d', { desc = "删除不保存到寄存器" })

-- 全选
keymap.set("n", "<C-a>", "ggVG", { desc = "全选" })

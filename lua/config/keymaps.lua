-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua

local keymap = vim.keymap

-- 插入模式：快速退出到 Normal 模式
keymap.set("i", "jk", "<Esc>", { desc = "Exit insert mode" })

-- 视觉模式：上下移动选中行块
keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- 说明：
-- LazyVim 默认已内置分屏（<leader>| 垂直分屏、<leader>- 水平分屏）与 <Esc> 清除搜索高亮，
-- 因此不再占用 <leader>s*（LazyVim 的 Search 快捷键前缀）。

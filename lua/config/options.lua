-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua

-- Neovide 专属配置
if vim.g.neovide then
  vim.o.guifont = "JetBrainsMono Nerd Font Mono:h18"
  vim.g.neovide_cursor_vfx_mode = "railgun"
  vim.g.neovide_scale_factor = 0.66
  -- Neovide 自带平滑动画，关闭 snacks 动画避免重叠
  vim.g.snacks_animate = false
end

-- 仅在项目存在 Prettier 配置文件时才启用 Prettier（避免与新项目的 Oxfmt 冲突）
vim.g.lazyvim_prettier_needs_config = true

local opt = vim.opt

-- 行号
opt.relativenumber = true
opt.number = true

-- 缩进
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.autoindent = true

-- 不自动折行
opt.wrap = false

-- 高亮光标行
opt.cursorline = true

-- 启用鼠标
opt.mouse = "a"

-- 系统剪贴板
opt.clipboard = "unnamedplus"

-- 默认新窗口向右和向下切分
opt.splitright = true
opt.splitbelow = true

-- 搜索忽略大小写（包含大写时精确匹配）
opt.ignorecase = true
opt.smartcase = true

-- 外观
opt.termguicolors = true
opt.signcolumn = "yes"

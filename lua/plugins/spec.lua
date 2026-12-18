-- 这里可以添加你自己的插件或覆盖 LazyVim 的插件配置

return {
  -- 颜色主题 - 使用 Tokyo Night
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      style = "storm", -- 可选: storm, moon, night, day
    },
  },

  -- Neo-tree 文件管理器配置 默认启用了该插件
  -- {
  --   "nvim-neo-tree/neo-tree.nvim",
  --   opts = {
  --     filesystem = {
  --       filtered_items = {
  --         hide_dotfiles = false,
  --         hide_gitignored = false,
  --       },
  --     },
  --   },
  -- },

  -- lualine 状态栏配置
  {
    "nvim-lualine/lualine.nvim",
    opts = {
      options = {
        component_separators = { left = "│", right = "│" },
        section_separators = { left = "", right = "" },
      },
    },
  },

  -- which-key 快捷键提示配置
  {
    "folke/which-key.nvim",
    opts = {
      icons = {
        breadcrumb = "│",
        separator = "→",
        group = "+",
      },
    },
  },

  -- LSP 微调：Python 将 import 整理交给 Ruff，保留 Pyright 类型检查
  -- 优先以 uv.lock / pyrightconfig.json 定位 monorepo 根目录，并自动使用根目录 .venv
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        pyright = {
          root_markers = {
            { "pyrightconfig.json", "uv.lock" },
            { "pyproject.toml", "setup.py", "setup.cfg", "requirements.txt", "Pipfile" },
            ".git",
          },
          before_init = function(_, config)
            local root_dir = config.root_dir
            if not root_dir then
              return
            end
            local is_win = vim.fn.has("win32") == 1 or vim.fn.has("win64") == 1
            local venv_python = root_dir .. (is_win and "/.venv/Scripts/python.exe" or "/.venv/bin/python")
            if vim.uv.fs_stat(venv_python) then
              config.settings = config.settings or {}
              config.settings.python = config.settings.python or {}
              if not config.settings.python.pythonPath then
                config.settings.python.pythonPath = venv_python
              end
            end
          end,
          settings = {
            pyright = {
              disableOrganizeImports = true,
            },
          },
        },
      },
    },
  },

  -- 格式化微调：仅在项目存在 Oxfmt 配置时才启用 oxfmt（与旧项目 Prettier 按配置自动隔离）
  {
    "stevearc/conform.nvim",
    optional = true,
    opts = {
      formatters = {
        oxfmt = {
          condition = function(_, ctx)
            return vim.fs.find(
              { ".oxfmtrc.json", ".oxfmtrc.jsonc", "oxfmt.config.ts" },
              { path = ctx.filename, upward = true }
            )[1] ~= nil
          end,
        },
      },
    },
  },

  -- 禁用一些你可能不需要的默认插件
  -- { "folke/flash.nvim", enabled = false },
  -- { "echasnovski/mini.pairs", enabled = false },
}
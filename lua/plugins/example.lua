return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatters = {
        ruff_fix = {
          prepend_args = { "check", "--unsafe-fixes" },
        },
      },
      formatters_by_ft = {
        python = { "ruff_fix", "ruff_format" },
      },
    },
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        ruff = {},
        pylsp = {
          settings = {
            pylsp = {
              plugins = {
                -- Since Ruff is now being "Paranoid,"
                -- disable everything in pylsp to avoid duplicate warnings.
                pycodestyle = { enabled = false },
                mccabe = { enabled = false },
                pyflakes = { enabled = false },
                flake8 = { enabled = false },
                autopep8 = { enabled = false },
                yapf = { enabled = false },
              },
            },
          },
        },
      },
    },
  },
  {
    "yetone/avante.nvim",
    event = "VeryLazy",
    lazy = false,
    version = false,
    opts = {
      -- your custom config
    },
    build = "make",
    dependencies = {
      "stevearc/dressing.nvim",
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "hrsh7th/nvim-cmp",
      "nvim-tree/nvim-web-devicons",
      {
        -- These two are required for command parsing and logging:
        "ColinKennedy/mega.cmdparse",
        dependencies = { "ColinKennedy/mega.logging" },
      },
    },
  },
  {
    "olivercederborg/poimandres.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      -- optional customization parameters:
      -- bold_vert_split = false,
      -- dim_nc_background = false,
      -- disable_background = false,
      -- disable_float_background = false,
      -- disable_italics = false,
    },
    config = function(_, opts)
      local blend = require("poimandres.utils").blend
      -- Subtle hint for LSP word/document highlights instead of the theme's
      -- solid bright blue2 background.
      local hint_bg = blend("blue2", "background2", 0.15)
      opts.highlight_groups = {
        LspReferenceText = { bg = hint_bg },
        LspReferenceRead = { bg = hint_bg },
        LspReferenceWrite = { bg = hint_bg },
        LspReferenceTarget = { bg = hint_bg },
      }
      require("poimandres").setup(opts)
    end,
  },
}

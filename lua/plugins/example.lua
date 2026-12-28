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
    "olivercederborg/poimandres.nvim",
    lazy = true,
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

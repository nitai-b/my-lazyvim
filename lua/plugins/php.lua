-- PHP / Laravel. The language server is chosen in lua/config/options.lua.
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        intelephense = {
          settings = {
            intelephense = {
              -- Laravel projects are formatted with Pint (below), so stop
              -- format-on-save from falling back to intelephense's own style.
              format = { enable = false },
            },
          },
        },
      },
    },
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = { php = { "pint" } },
      formatters = {
        pint = {
          -- Pint is a PHP program: skip it quietly when php is not installed.
          condition = function()
            return vim.fn.executable("php") == 1
          end,
        },
      },
    },
  },
  {
    "mfussenegger/nvim-lint",
    -- phpcs defaults to the PEAR standard, which flags normal Laravel code.
    opts = { linters_by_ft = { php = {} } },
  },
}

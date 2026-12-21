---@type LazyPluginSpec[]
return {
  {
    "nvim-treesitter",
    ---@type plugins.treesitter.config
    opts = {
      ensure_installed = {
        "gotmpl",
      },
    },
  },

  {
    "conform.nvim",
    ---@type plugins.conform.config
    opts = {
      formatters = {
        gotmplfmt = {
          command = "gotmplfmt",
          args = {},
        },
      },
      formatters_by_ft = {
        gotmpl = { "gotmplfmt" },
      },
    },
  },
}

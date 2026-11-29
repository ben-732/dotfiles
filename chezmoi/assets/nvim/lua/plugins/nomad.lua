return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        hcl = { "nomad_fmt" },
      },
      formatters = {
        nomad_fmt = {
          command = "nomad",
          args = { "fmt", "-" },
          stdin = true,
        },
      },
    },
  },
}

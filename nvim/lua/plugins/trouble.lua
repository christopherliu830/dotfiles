return {
  "folke/trouble.nvim",
  opts = {
    modes = {
      diagnostics = {
        auto_close = true,
        win = {
          type = "split",
          position = "right",
          size = { width = 80 },
        },
      },
    },
  },
}

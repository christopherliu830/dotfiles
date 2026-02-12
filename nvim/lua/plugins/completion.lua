return {
  {
    "saghen/blink.cmp",
    opts = {
      enabled = function()
        return false
      end,
      cmdline = {
        enabled = true,
        keymap = {
          ["<C-k>"] = { "select_prev", "fallback" },
          ["<C-j>"] = { "select_next", "fallback" },
          ["<C-l>"] = { "accept", "fallback" },
        },
      },
      keymap = {
        ["<C-k>"] = { "select_prev", "fallback" },
        ["<C-j>"] = { "select_next", "fallback" },
        ["<C-l>"] = { "accept", "fallback" },
      },
    },
  },
}

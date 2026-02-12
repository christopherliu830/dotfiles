local picker_excluded = { "*.png", "*.wav" }

return {
  "snacks.nvim",
  opts = {
    scroll = { enabled = false },
    indent = { enabled = false },
  },
  keys = {
    { "<leader>fF", LazyVim.pick("files"), desc = "Find Files (Root Dir)" },
    { "<leader>ff", LazyVim.pick("files", { root = false, exclude = picker_excluded }), desc = "Find Files (cwd)" },
    {
      "<leader>gj",
      function()
        Snacks.terminal("jjui", {
          width = 0.6,
          height = 0.6,
          wo = {
            spell = false,
            wrap = false,
          },
        })
      end,
    },
    {
      "<leader>fp",
      function()
        Snacks.picker.projects({
          dev = "E:\\",
          patterns = { ".git", "Makefile", "package.json", ".jj", "build.zig" },
          matcher = {
            cwd_bonus = true,
          },
          max_depth = 3,
        })
      end,
    },
  },
}

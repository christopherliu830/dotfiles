return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      zls = {
        mason = false,
        keys = {
          {
            "<leader>cc",
            function()
              local root = LazyVim.root()
              local project_dir = os.getenv("HY_PROJECT_DIR")
              local cwd = project_dir or root
              Snacks.terminal.toggle("zig build --error-style minimal", {
                cwd = cwd,
                win = { position = "right" },
                auto_insert = false,
                start_insert = false,
              })
            end,
          },
        },
      },
    },
  },
}

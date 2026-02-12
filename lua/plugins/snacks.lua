return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      sources = {
        explorer = {
          -- Prevent any window from closing on Esc
          win = {
            input = {
              keys = {
                ["<Esc>"] = { "nop", desc = "Do nothing" },
              },
            },
            list = {
              keys = {
                ["<Esc>"] = { "nop", desc = "Do nothing" },
              },
            },
          },
        },
      },
    },
  },
}

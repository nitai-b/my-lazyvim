-- Make Ctrl+N close the explorer when focus is inside it
-- (Snacks normally uses Ctrl+N there to move down the list).
return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      sources = {
        explorer = {
          win = {
            list = { keys = { ["<c-n>"] = "close" } },
            input = { keys = { ["<c-n>"] = { "close", mode = { "n", "i" } } } },
          },
        },
      },
    },
  },
}

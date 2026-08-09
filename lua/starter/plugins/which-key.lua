return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    preset = "modern",
    delay = 300,
    spec = {
      { "<leader>b", group = "Buffers & breakpoints" },
      { "<leader>d", group = "Debug & diagnostics" },
      { "<leader>f", group = "Find" },
      { "<leader>l", group = "Lazy" },
      { "<leader>m", group = "Tools & messages" },
      { "<leader>s", group = "Splits" },
      { "<leader>t", group = "Tabs & trouble" },
      { "<leader>x", group = "Xcode" },
    },
  },
  keys = {
    {
      "<leader>?",
      function()
        require("which-key").show({ global = false })
      end,
      desc = "Buffer-local keymaps",
    },
  },
}

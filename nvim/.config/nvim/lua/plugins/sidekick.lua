return {
  "folke/sidekick.nvim",
  keys = {
    { "<leader>aa", function() require("sidekick.cli").toggle() end, desc = "Toggle cli" },
    { "<leader>aC", function() require("sidekick.cli").close() end, desc = "Close session" },
    { "<leader>ap", function() require("sidekick.cli").prompt() end, mode = { "n", "x" }, desc = "Select prompt" },
    { "<leader>af", function() require("sidekick.cli").send { msg = "{file}" } end, desc = "Send file" },
    { "<leader>ad", function() require("sidekick.cli").send { msg = "{diagnostics}" } end, desc = "Send diagnostics" },
    { "<leader>aq", function() require("sidekick.cli").send { msg = "{quickfix}" } end, desc = "Send quickfix" },
    {
      "<leader>at",
      function() require("sidekick.cli").send { msg = "{this}" } end,
      mode = { "x", "n" },
      desc = "Send this",
    },
  },
  ---@class sidekick.Config
  opts = {
    cli = {
      mux = {
        enabled = true,
        backend = vim.env.REX_BLOCK and "rex" or "tmux",
        create = "split",
      },
      ---@class sidekick.win.Opts
      win = {
        layout = "right",
        ---@type table<string, sidekick.cli.Keymap|false>
        keys = {
          buffers = { "<c-b>", "buffers", mode = "nt", desc = "open buffer picker" },
          files = { "<c-f>", "files", mode = "nt", desc = "open file picker" },
          hide_n = { "q", "hide", mode = "n", desc = "hide the terminal window" },
          hide_ctrl_q = { "<c-q>", "hide", mode = "n", desc = "hide the terminal window" },
          hide_ctrl_dot = { "<c-.>", "hide", mode = "nt", desc = "hide the terminal window" },
          hide_ctrl_z = {
            "<c-z>",
            "blur",
            mode = "nt",
            desc = "go back to the previous window without hiding the terminal",
          },
          prompt = { "<c-p>", "prompt", mode = "t", desc = "insert prompt or context" },
          stopinsert = { "<c-q>", "stopinsert", mode = "t", desc = "enter normal mode" },
          nav_left = { "<c-h>", "nav_left", expr = true, desc = "navigate to the left window" },
          nav_down = { "<c-j>", "nav_down", expr = true, desc = "navigate to the below window" },
          nav_up = { "<c-k>", "nav_up", expr = true, desc = "navigate to the above window" },
          nav_right = { "<c-l>", "nav_right", expr = true, desc = "navigate to the right window" },
        },
      },
    },
  },
  dependencies = {
    { "gonstoll/sidekick-rex.nvim", opts = {} },
  },
}

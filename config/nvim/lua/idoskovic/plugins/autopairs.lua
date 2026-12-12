-- Auto-close brackets and quotes in every language: typing ( [ { " ' ` inserts the pair,
-- typing the closing char jumps over it, <BS> deletes both, and <CR> between {} opens an
-- indented block. Also adds "(" after accepting a function/method completion in nvim-cmp.
return {
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    dependencies = { "hrsh7th/nvim-cmp" },
    config = function()
      require("nvim-autopairs").setup({
        check_ts = false, -- no nvim-treesitter in this config
        fast_wrap = {}, -- <M-e> wraps the next word/expression in a pair
      })

      local cmp_autopairs = require("nvim-autopairs.completion.cmp")
      require("cmp").event:on("confirm_done", cmp_autopairs.on_confirm_done())
    end,
  },
}

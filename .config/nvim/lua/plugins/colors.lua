return {
  -- {
  --   "vcraescu/islands-dark.nvim",
  --   priority = 1000, -- Load before other plugins
  --   config = function()
  --     require("islands-dark").setup({
  --       -- Your configuration here (optional)
  --     })
  --     vim.cmd("colorscheme islands-dark")
  --   end,
  -- },

  {
    "AstroNvim/astrotheme",
    lazy = false,
    priority = 1000,
    config = function()
      require("astrotheme").setup()
      vim.cmd([[colorscheme astrodark]])
    end,
  },
}

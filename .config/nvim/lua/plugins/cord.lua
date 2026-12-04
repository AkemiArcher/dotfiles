local icon_theme, icon_flavor = unpack({
  "classic", -- 'default', 'atom', 'catppuccin', 'minecraft', 'void', 'classic'
  "dark", -- 'dark', 'light', 'accent'
})

return {
  {
    "vyfor/cord.nvim",
    ---@type CordConfig
    opts = {
      display = {
        theme = icon_theme,
        flavor = icon_flavor,
        swap_fields = true, -- show the workspace name above the file name
      },
      variables = true,
      text = {
        workspace = "In ${workspace}",
      },
    },
  },
}

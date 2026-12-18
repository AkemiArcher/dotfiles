local function disable_at_string()
  local node = vim.treesitter.get_node()
  if node then
    local type = node:type()

    if type:match("string") then
      return false
    end
  end
  return true
end

return {
  "saghen/blink.cmp",
  opts = {
    completion = {
      keyword = { range = "prefix" },
      list = { selection = { preselect = true, auto_insert = true } },
      accept = { auto_brackets = { enabled = true } },
      menu = {
        auto_show = disable_at_string,
        draw = {
          padding = { 0, 1 }, -- padding only on right side
          components = {
            kind_icon = {
              text = function(ctx)
                return " " .. ctx.kind_icon .. ctx.icon_gap .. " "
              end,
            },
          },
        },
        border = "rounded",
      },
      documentation = {
        auto_show = true,
        auto_show_delay_ms = 200,
      },
      -- signature = { window = { border = "rounded" } },
      ghost_text = { enabled = false },
    },
    keymap = {
      ["<Tab>"] = { "accept", "snippet_forward", "fallback_to_mappings" },
    },
  },
}

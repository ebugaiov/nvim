local keys = {
  { icon = " ", key = "e", desc = "Tree", action = function() vim.cmd("Neotree float toggle reveal") end },
  { icon = " ", key = "f", desc = "Find", action = ":lua Snacks.dashboard.pick('files')" },
  { icon = " ", key = "g", desc = "Grep", action = ":lua Snacks.dashboard.pick('live_grep')" },
  { icon = "󰒲 ", key = "L", desc = "Lazy", action = ":Lazy" },
  { icon = " ", key = "q", desc = "Quit", action = ":qa" },
}

local function keys_inline()
  local text = {}
  local items = {}

  for i, k in ipairs(keys) do
    if i > 1 then
      table.insert(text, { "  ", hl = "SnacksDashboardDesc" })
    end
    table.insert(text, { k.icon, hl = "SnacksDashboardIcon" })
    table.insert(text, { k.desc .. " ", hl = "SnacksDashboardDesc" })
    table.insert(text, { "[" .. k.key .. "]", hl = "SnacksDashboardKey" })

    -- keep keybindings active, but don't render a separate line per item
    table.insert(items, { key = k.key, action = k.action, hidden = true })
  end

  table.insert(items, 1, { text = text, align = "center", padding = 1 })
  return items
end

return {
  {
    "folke/snacks.nvim",
    lazy = false,
    ---@type snacks.Config
    opts = {
      dashboard = {
        sections = {
          { section = "header" },
          keys_inline,
          { icon = " ", title = "Recent", section = "recent_files", indent = 2, padding = 1 },
          { icon = " ", title = "Projects", section = "projects", indent = 2, padding = 1 },
          { section = "startup" },
        },
      },
    },
  },
}

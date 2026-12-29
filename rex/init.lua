-- /Users/bkmobil/.config/rex/init.lua

-- Keybindings (must be placed before the final return statement)
rex.bind("cmd+r", "pane.split", { direction = "right" })
rex.bind("cmd+enter", "pane.split", { direction = "right" })
rex.bind("cmd+u", "pane.split", { direction = "down" })

-- Vim-style split navigation
rex.bind("cmd+h", "pane.focus", { direction = "left" })
rex.bind("cmd+j", "pane.focus", { direction = "down" })
rex.bind("cmd+k", "pane.focus", { direction = "up" })
rex.bind("cmd+l", "pane.focus", { direction = "right" })

-- Cycle splits
rex.bind("cmd+n", "pane.focus", { direction = "next" })
rex.bind("cmd+p", "pane.focus", { direction = "previous" })

-- Close pane
rex.bind("ctrl+z", "pane.close")

-- Configuration Options (return table must be at the very bottom)
return {
  -- Typography & Cursor
  font_family = "TX02 Nerd Font Mono",
  font_size = 14,
  cursor_style = "bar",

  -- Themes & Color Schemes
  theme = "Midnight Tundra",

  -- Interface & Panes Configuration
  panes = {
    style = "compact",
    show_headers = false,
    active_pane = {
      highlight_edges = true,
      highlight_opacity = 0.50,
    },
  },

  -- Window & Appearance Settings
  padding = {
    x = 20,
    y = 20,
  },
  unfocused_opacity = 0.8,

  -- Terminal Behavior
 -- scrollback_limit = 10000,
  copy_on_select = true,
  hide_mouse_when_typing = true,
  option_as_alt = true,
}


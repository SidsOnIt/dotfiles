local wezterm = require("wezterm")
local config = wezterm.config_builder()

-- Window styling and appearance
config.window_decorations = "INTEGRATED_BUTTONS|RESIZE"
config.integrated_title_buttons = { "Hide", "Maximize", "Close" }
config.window_frame = {
  active_titlebar_bg = '#000000',
  inactive_titlebar_bg = '#000000'
}
config.integrated_title_button_alignment = "Right"
config.window_background_opacity = 0.85
config.default_prog = { 'nu' }
config.default_cwd = wezterm.home_dir .. "/Hub/"
config.window_padding = {
  left = 10,
  right = 10,
  top = 10,
  bottom = 0,
}

-- Custom Hotkeys
config.keys = {
  -- Vertical Split (Top/Bottom) with Ctrl + [
  {
    key = '[',
    mods = 'CTRL',
    action = wezterm.action.SplitVertical { domain = 'CurrentPaneDomain' },
  },

  -- Horizontal Split (Left/Right) with Ctrl + ]
  {
    key = ']',
    mods = 'CTRL',
    action = wezterm.action.SplitHorizontal { domain = 'CurrentPaneDomain' },
  },

  -- Resize Panes with Ctrl + Arrow Keys
  { key = 'LeftArrow',  mods = 'CTRL', action = wezterm.action.AdjustPaneSize { 'Left', 4 } },
  { key = 'RightArrow', mods = 'CTRL', action = wezterm.action.AdjustPaneSize { 'Right', 4 } },
  { key = 'UpArrow',    mods = 'CTRL', action = wezterm.action.AdjustPaneSize { 'Up', 4 } },
  { key = 'DownArrow',  mods = 'CTRL', action = wezterm.action.AdjustPaneSize { 'Down', 4 } },

  -- Switch active split/pane with Ctrl + Shift + Arrow Keys
  { key = 'LeftArrow',  mods = 'CTRL|SHIFT', action = wezterm.action.ActivatePaneDirection('Left') },
  { key = 'RightArrow', mods = 'CTRL|SHIFT', action = wezterm.action.ActivatePaneDirection('Right') },
  { key = 'UpArrow',    mods = 'CTRL|SHIFT', action = wezterm.action.ActivatePaneDirection('Up') },
  { key = 'DownArrow',  mods = 'CTRL|SHIFT', action = wezterm.action.ActivatePaneDirection('Down') },
}

return config

local wezterm = require("wezterm")
local config = wezterm.config_builder()

config.window_decorations = "INTEGRATED_BUTTONS|RESIZE"
config.integrated_title_buttons = { "Hide", "Maximize", "Close" }
config.integrated_title_button_alignment = "Right"

config.window_padding = {
  left = 10,
  right = 10,
  top = 10,
  bottom = 0,
}
return config

-- Pull in the wezterm API
local wezterm = require("wezterm")
 
-- This will hold the configuration
local config = wezterm.config_builder()

config.color_scheme = "rose-pine-moon"
config.max_fps = 120
config.font = wezterm.font("Hack Nerd Font", { weight = "Regular" })
config.font_size = 15.0
 
config.enable_tab_bar = true
config.use_fancy_tab_bar = false
config.hide_tab_bar_if_only_one_tab = true
config.window_decorations = "RESIZE"
config.window_frame = {
  font = wezterm.font("Hack Nerd Font", { weight = "Bold" }),
  font_size = 13.0,
}
 
config.window_background_opacity = 0.8
config.macos_window_background_blur = 50

config.inactive_pane_hsb = {
  saturation = 0.0,
  brightness = 0.5,
}


local maximize_window = wezterm.action_callback(function(window, _pane) 
  window:maximize()
end)
 
config.disable_default_key_bindings = true
config.leader = { key = "Space", mods = "SHIFT" }
config.keys = {
  { key = "c", mods = "CMD", action = wezterm.action.CopyTo("Clipboard") },
  { key = "v", mods = "CMD", action = wezterm.action({ PasteFrom = "Clipboard" }) },
  { key = "Enter", mods = "CMD|SHIFT", action = wezterm.action.ToggleFullScreen },
  { key = "w", mods = "CMD", action = wezterm.action.CloseCurrentTab({ confirm = true }) },
  { key = "c", mods = "LEADER", action = wezterm.action.SpawnTab("CurrentPaneDomain") },

  -- splits, held with just Cmd
  -- wezterm's names describe the cut direction, not the divider: SplitHorizontal
  -- puts panes side-by-side (vertical divider), SplitVertical stacks them
  { key = "\\", mods = "CMD", action = wezterm.action.SplitHorizontal({ domain = "CurrentPaneDomain" }) },
  { key = "-", mods = "CMD", action = wezterm.action.SplitVertical({ domain = "CurrentPaneDomain" }) },

  -- pane nav, hjkl shifted one key right: j=left, k=up, l=down, ;=right
  { key = "j", mods = "CMD|SHIFT", action = wezterm.action.ActivatePaneDirection("Left") },
  { key = "k", mods = "CMD|SHIFT", action = wezterm.action.ActivatePaneDirection("Up") },
  { key = "l", mods = "CMD|SHIFT", action = wezterm.action.ActivatePaneDirection("Down") },
  { key = ";", mods = "CMD|SHIFT", action = wezterm.action.ActivatePaneDirection("Right") },
}

return config

local wezterm = require 'wezterm'
local config = wezterm.config_builder()

config.color_scheme = "Blazer"
config.window_background_opacity = 0.8

config.mouse_bindings = {
  -- Slower scroll up/down (3 lines instead of Page Up/Down)
  {
    event = { Down = { streak = 1, button = { WheelUp = 1 } } },
    mods = 'NONE',
    action = wezterm.action.ScrollByLine(-3),
    alt_screen = false,
  },
  {
    event = { Down = { streak = 1, button = { WheelDown = 1 } } },
    mods = 'NONE',
    action = wezterm.action.ScrollByLine(3),
    alt_screen = false,
  },
}

config.keys = {
  {
    key = 'c',
    mods = 'CTRL',
    action = wezterm.action_callback(function(window, pane)
      local sel = window:get_selection_text_for_pane(pane)
      if not sel or sel == '' then
        window:perform_action(wezterm.action.SendKey { key = 'c', mods = 'CTRL' }, pane)
      else
        window:perform_action(wezterm.action { CopyTo = 'ClipboardAndPrimarySelection' }, pane)
      end
    end),
  },
  { key = 'v', mods = 'CTRL', action = wezterm.action.PasteFrom 'Clipboard' },
  {
    key = 'v',
    mods = 'SHIFT|CTRL',
    action = wezterm.action_callback(function(window, pane)
      window:perform_action(wezterm.action.SendKey { key = 'v', mods = 'CTRL' }, pane)
    end),
  },
  {
    key = 'V',
    mods = 'SHIFT|CTRL',
    action = wezterm.action_callback(function(window, pane)
      window:perform_action(wezterm.action.SendKey { key = 'v', mods = 'CTRL' }, pane)
    end),
  },
}

config.initial_cols = 120
config.initial_rows = 28
config.font_size = 10

return config

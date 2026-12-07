local wezterm = require("wezterm")

local config = wezterm.config_builder()

config.keys = {}

-- Color scheme with fallback
pcall(function()
  config.color_scheme = 'Gruvbox Dark (Gogh)'
end)

-- Font configuration with fallback
local success, err = pcall(function()
  config.font = wezterm.font("MesloLGS Nerd Font Mono")
end)
if not success then
  config.font = wezterm.font_with_fallback({
    "Meslo LG S",
    "Monaco",
  })
end
config.font_size = 15

config.enable_tab_bar = true
config.tab_bar_at_bottom = true

config.window_decorations = "RESIZE"

config.window_background_opacity = 0.8
config.macos_window_background_blur = 60

for i = 1, 8 do
  table.insert(config.keys, {
    key = tostring(i),
    mods = 'CTRL',
    action = wezterm.action.MoveTab(i - 1),
  })
end

-- and finally, return the configuration to wezterm
return config

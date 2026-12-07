-- Pull in the wezterm API
local wezterm = require("wezterm")

-- This will hold the configuration.
local config = wezterm.config_builder()

-- This is where you actually apply your config choices.

-- or, changing the font size and color scheme.
config.font_size = 17
config.color_scheme = "Catppuccin Mocha"
-- config.color_scheme = "Tokyo Night"
-- config.color_scheme = "rose-pine"
config.enable_tab_bar = false
config.window_decorations = "RESIZE"
config.font = wezterm.font("JetBrainsMono Nerd Font Mono", { weight = "Medium" })
-- config.font = wezterm.font("GeistMono Nerd Font Mono", { weight = "Medium" })
config.line_height = 1.2
-- config.window_background_opacity = 0.9
-- config.macos_window_background_blur = 60
-- Finally, return the configuration to wezterm:
config.use_cap_height_to_scale_fallback_fonts = true
return config

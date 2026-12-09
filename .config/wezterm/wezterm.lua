local wezterm = require 'wezterm'
local config = wezterm.config_builder()

-- Catppuccin Mocha (https://catppuccin.com/palette), shared with .config/starship.toml
local palette = {
    crust    = "#11111b",
    mantle   = "#181825",
    base     = "#1e1e2e",
    surface0 = "#313244",
    surface1 = "#45475a",
    overlay0 = "#6c7086",
    subtext0 = "#a6adc8",
    text     = "#cdd6f4",
    mauve    = "#cba6f7",
}

-- WezTerm ships Catppuccin; only the tab bar is overridden to match the prompt
local scheme = wezterm.color.get_builtin_schemes()["Catppuccin Mocha"]
scheme.tab_bar = {
    background = palette.crust,
    active_tab = { bg_color = palette.surface0, fg_color = palette.mauve, intensity = "Bold" },
    inactive_tab = { bg_color = palette.crust, fg_color = palette.overlay0 },
    inactive_tab_hover = { bg_color = palette.mantle, fg_color = palette.subtext0 },
    new_tab = { bg_color = palette.crust, fg_color = palette.overlay0 },
    new_tab_hover = { bg_color = palette.mantle, fg_color = palette.mauve },
}
config.color_schemes = { ["Catppuccin Mocha"] = scheme }
config.color_scheme = "Catppuccin Mocha"

wezterm.on("gui-startup", function(cmd)
    local screen            = wezterm.gui.screens().active
    local ratio             = 0.7
    local width, height     = screen.width * ratio, screen.height * ratio
    -- Keep any program passed via `wezterm start -- <cmd>`
    local args = cmd or {}
    args.position = {
        x = (screen.width - width) / 2,
        y = (screen.height - height) / 2,
        origin = 'ActiveScreen' }
    local tab, pane, window = wezterm.mux.spawn_window(args)
    -- window:gui_window():maximize()
    window:gui_window():set_inner_size(width, height)
  end)

-- Font Configurations
config.font_size = 14
config.line_height = 1.2
-- DankMono is a paid font; fall back to the free JetBrainsMono Nerd Font
-- (brew install --cask font-jetbrains-mono-nerd-font) so icons still render.
config.font = wezterm.font_with_fallback({
    "DankMono Nerd Font",
    "JetBrainsMono Nerd Font",
})

-- Key Bindings
config.keys = {
    {
        key = "w",
        mods = "CMD",
        action = wezterm.action.CloseCurrentPane {
            confirm = false,
        },
    },
    {
        key = "d",
        mods = "CMD",
        action = wezterm.action.SplitHorizontal {
            domain = "CurrentPaneDomain"
        },
    },
    {
        key = "d",
        mods = "CMD|SHIFT",
        action = wezterm.action.SplitVertical {
            domain = "CurrentPaneDomain"
        },
    },
    {
        key = "x",
        mods = "CMD",
        -- Clear screen + scrollback without typing into the running program
        action = wezterm.action.Multiple {
            wezterm.action.ClearScrollback "ScrollbackAndViewport",
            wezterm.action.SendKey { key = "l", mods = "CTRL" },
        },
    },
    {
        key = "Enter",
        mods = "CMD|SHIFT",
        action = wezterm.action.TogglePaneZoomState,
    },
    -- Toggle k8s context in the Starship prompt (toggle_k8s_widget in .zshrc)
    {
        key = "k",
        mods = "CMD",
        action = wezterm.action.SendString("\x1b[1;P1"),
    },
    {
        key = "LeftArrow",
        mods = "OPT",
        action = wezterm.action.SendString("\x1bb")
    },
    {
        key = "RightArrow",
        mods = "OPT",
        action = wezterm.action.SendString("\x1bf")
    },
    -- Pane navigation
    {
        key = "LeftArrow",
        mods = "CMD|OPT",
        action = wezterm.action.ActivatePaneDirection "Left",
    },
    {
        key = "RightArrow",
        mods = "CMD|OPT",
        action = wezterm.action.ActivatePaneDirection "Right",
    },
    {
        key = "UpArrow",
        mods = "CMD|OPT",
        action = wezterm.action.ActivatePaneDirection "Up",
    },
    {
        key = "DownArrow",
        mods = "CMD|OPT",
        action = wezterm.action.ActivatePaneDirection "Down",
    },
}

-- Background: Catppuccin base at 70% opacity, blurred (color comes from the scheme's bg)
config.window_background_opacity = 0.70
config.macos_window_background_blur = 40

-- Window Frame (Border)
config.window_frame = {
    border_left_width = 2,
    border_right_width = 2,
    border_bottom_height = 2,
    border_top_height = 2,
    border_left_color = palette.surface1,
    border_right_color = palette.surface1,
    border_bottom_color = palette.surface1,
    border_top_color = palette.surface1,
    -- Tab bar strip (shown when more than one tab is open)
    active_titlebar_bg = palette.crust,
    inactive_titlebar_bg = palette.crust,
}

-- Misc Configurations
config.max_fps = 120
config.prefer_egl = true
config.hide_tab_bar_if_only_one_tab = true
-- config.window_decorations = "RESIZE"
config.scrollback_lines = 50000
config.adjust_window_size_when_changing_font_size = false

-- Padding
config.window_padding = {
    left = 8,
    right = 8,
    top = 8,
    bottom = 8,
}

-- Dim inactive panes
config.inactive_pane_hsb = {
    saturation = 0.8,
    brightness = 0.6,
}

return config

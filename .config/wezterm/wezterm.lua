local wezterm = require 'wezterm'
local config = wezterm.config_builder()

-- Monokai Pro, default "pro" filter (same palette as loctvl842/monokai-pro.nvim),
-- shared with .config/starship.toml and Neovim. WezTerm's built-in
-- "Monokai Pro (Gogh)" uses a lighter #363537 background, so it's defined here.
local palette = {
    dark2      = "#19181a",
    dark1      = "#221f22",
    background = "#2d2a2e",
    text       = "#fcfcfa",
    red        = "#ff6188", -- accent1
    orange     = "#fc9867", -- accent2
    yellow     = "#ffd866", -- accent3
    green      = "#a9dc76", -- accent4
    cyan       = "#78dce8", -- accent5
    purple     = "#ab9df2", -- accent6
    dimmed1    = "#c1c0c0",
    dimmed2    = "#939293",
    dimmed3    = "#727072",
    dimmed4    = "#5b595c",
    dimmed5    = "#403e41",
}

config.color_schemes = {
    ["Monokai Pro"] = {
        foreground      = palette.text,
        background      = palette.background,
        cursor_bg       = palette.text,
        cursor_fg       = palette.background,
        cursor_border   = palette.text,
        compose_cursor  = palette.orange,
        selection_bg    = palette.dimmed4,
        selection_fg    = palette.text,
        scrollbar_thumb = palette.dimmed5,
        split           = palette.dimmed5,
        -- black, red, green, yellow, blue, magenta, cyan, white
        -- (Monokai Pro has no blue; orange takes that slot, as in the official ports)
        ansi = {
            palette.dimmed5, palette.red, palette.green, palette.yellow,
            palette.orange, palette.purple, palette.cyan, palette.text,
        },
        brights = {
            palette.dimmed3, palette.red, palette.green, palette.yellow,
            palette.orange, palette.purple, palette.cyan, palette.text,
        },
        tab_bar = {
            background = palette.dark1,
            active_tab = { bg_color = palette.background, fg_color = palette.yellow, intensity = "Bold" },
            inactive_tab = { bg_color = palette.dark1, fg_color = palette.dimmed3 },
            inactive_tab_hover = { bg_color = palette.background, fg_color = palette.dimmed1 },
            new_tab = { bg_color = palette.dark1, fg_color = palette.dimmed3 },
            new_tab_hover = { bg_color = palette.background, fg_color = palette.yellow },
        },
    },
}
config.color_scheme = "Monokai Pro"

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

-- Background: Monokai Pro at 70% opacity, blurred (color comes from the scheme's bg)
config.window_background_opacity = 0.70
config.macos_window_background_blur = 40

-- Window Frame (Border)
config.window_frame = {
    border_left_width = 2,
    border_right_width = 2,
    border_bottom_height = 2,
    border_top_height = 2,
    border_left_color = palette.dimmed5,
    border_right_color = palette.dimmed5,
    border_bottom_color = palette.dimmed5,
    border_top_color = palette.dimmed5,
    -- Tab bar strip (shown when more than one tab is open)
    active_titlebar_bg = palette.dark1,
    inactive_titlebar_bg = palette.dark1,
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

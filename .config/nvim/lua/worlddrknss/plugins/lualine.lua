-- ============================================================
-- Lualine is a statusline plugin for Neovim written in Lua.
-- ============================================================
-- Theme ships with monokai-pro.nvim (plugins/colorscheme.lua)
return {
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons', 'loctvl842/monokai-pro.nvim' },
    opts = {
        options = { theme = 'monokai-pro' },
    },
}

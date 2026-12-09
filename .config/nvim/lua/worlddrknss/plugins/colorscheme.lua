-- ============================================================
-- Monokai Pro (default "pro" filter), matching WezTerm and Starship.
-- The editor background is transparent so WezTerm's blurred
-- background shows through; floats and menus stay solid.
-- ============================================================
return {
    'loctvl842/monokai-pro.nvim',
    lazy = false,
    priority = 1000,
    opts = {
        filter = 'pro',
        transparent_background = true,
        background_clear = { 'neo-tree' },
    },
    config = function(_, opts)
        require('monokai-pro').setup(opts)
        vim.cmd.colorscheme('monokai-pro')
    end,
}

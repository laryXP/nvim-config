return {

    -- ----- UI/ICONS基础库
    { 'nvim-mini/mini.icons', version = '*' },



    -- ----- 窗口样式实现插件
    -- lualine
    {
        'nvim-lualine/lualine.nvim',

        dependencies = { 'nvim-mini/mini.icons' },

        config = function()
            require('lualine').setup()
        end
    }
}

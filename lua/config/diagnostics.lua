-- ----- 诊断下划线的高亮组样式 ----- --
-- 通过高亮定义函数来设置诊断的hightlight group样式规则
-- 线种类：underline(直线) undercurl(波浪线) underdouble(双下划线) underdashed(虚线)
-- 错误：红色波浪线
vim.api.nvim_set_hl(0, "DiagnosticUnderlineError", { undercurl = true, sp = "Red" })

-- 警告：黄色波浪线
vim.api.nvim_set_hl(0, "DiagnosticUnderlineWarn", { undercurl = true, sp = "Yellow" })

-- 信息：蓝色波浪线
vim.api.nvim_set_hl(0, "DiagnosticUnderlineInfo", { undercurl = true, sp = "Blue" })

-- 提示：绿色波浪线
vim.api.nvim_set_hl(0, "DiagnosticUnderlineHint", { undercurl = true, sp = "Green" })



-- ----- 设置诊断信息默认的显示行为 ----- --
vim.diagnostic.config({

    -- 配置插入模式下诊断
    update_in_insert = false,

    -- 配置诊断下划线
    -- severity的选择项：HIT(提示) INFO(信息) WARN(警告) ERROR(错误)
    underline = { severity = { min = vim.diagnostic.severity.HINT } },

    -- 配置诊断提示信息
    virtual_text = { prefix="●", spacing=8, severity = { min = vim.diagnostic.severity.WARN } },

    -- 配置震度信息浮动窗
    float = { border = "rounded", source = "always" },

    -- 配置左侧栏诊断标志
    signs = { severity = { min = vim.diagnostic.severity.WARN } }

})



-- ----- 诊断相关快捷键 ----- --
-- 设置诊断弹窗函数快捷键
vim.keymap.set('n', '<leader>e', function() vim.diagnostic.open_float(0, {scope='line'}) end, {desc='Line diagnostics'})




-- ----- 快捷键介绍 ----- --
-- [d : 上一个诊断
-- ]d : 下一个诊断
-- <leader>e : 当前行诊断详细信息

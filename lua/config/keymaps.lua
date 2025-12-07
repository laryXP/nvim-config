local g = vim.g
local keymap = vim.keymap
local opts = { noremap = true, silent = true }



-- ------- 设置主键 ------- --
g.mapleader = ' '



-- ------- 插入模式 ------- --
-- 重置插入模式推出键
keymap.set('i', 'ei', '<ESC>', opts)
keymap.set('i', '<C-v>', '<C-r>+', opts)



-- ------- 普通模式 ------- --
keymap.set('n', '9', '$', opts)                  -- 跳转行尾快捷键
keymap.set('n', 'U', '<C-r>', opts)              -- 反向撤销快捷键
keymap.set('n', '<leader>nh', ':nohl<CR>', opts) -- 取消匹配高亮快捷键
keymap.set('n', '<leader>w', ':w<CR>', opts)     -- 保存快捷键
keymap.set('n', '<leader>q', ':q<CR>', opts)     -- 退出快捷键
keymap.set('n', '<leader>x', ':x<CR>', opts)     -- 保存退出快捷键
keymap.set('n', '<leader>l', '<C-w>l', opts)     -- 向右切换窗口
keymap.set('n', '<leader>h', '<C-w>h', opts)     -- 向左切换窗口
keymap.set('n', '<leader>j', '<C-w>j', opts)     -- 向下切换窗口
keymap.set('n', '<leader>k', '<C-w>k', opts)     -- 向上切换窗口

-- window
keymap.set('n', '<leader>wv', '<C-w>v', opts) -- 水平分割窗口
keymap.set('n', '<leader>ws', '<C-w>s', opts) -- 垂直分割窗口
keymap.set('n', '<leader>|', '<C-w>|', opts)  -- 最大化当前窗口
keymap.set('n', '<leader>=', '<C-w>=', opts)  -- 平均窗口占比

-- buffer
keymap.set('n', 'bn', ':bn<CR>', opts) -- 切换下一个buffer
keymap.set('n', 'bp', ':bp<CR>', opts) -- 切换上一个buffer
keymap.set('n', 'bd', ':bd<CR>', opts) -- 关闭当前buffer

-- Lazy.vim
keymap.set('n', '<leader>L', ':Lazy<CR>', opts) -- Lazy面板快捷键

-- Mason.vim
keymap.set('n', '<Leader>M', ':Mason<CR>', opts) -- Mason面板快捷键

-- conform
-- 在插件中设置


-- ------- 可视模式 ------- --
keymap.set('v', '<C-c>', '"+y', opts) -- 设置复制快捷键
keymap.set('v', '<C-x>', '"+d', opts) -- 设置剪切快捷键
keymap.set('v', '<C-v>', '"+p', opts) -- 设置粘贴快捷键
keymap.set('v', '9', '$', opts)       -- 设置跳转行尾快捷键




-- ----- 相关命令/API
-- 命令
-- :map     查看所有快捷键
-- :nmap    查看所有normal模式下的快捷键
-- :vmap    查看所有visaul模式下的快捷键
-- :imap    查看所有insert模式下的快捷键


-- 编辑操作命令
-- va) ：选择当前()括号内的所有内容
-- va} ：选择当前{}括号内的所有内容

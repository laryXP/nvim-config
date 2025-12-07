local opt = vim.opt

-- ----- 界面显示 ----- --
vim.cmd("syntax on") -- 启用语法高亮
vim.cmd("colorscheme habamax") -- 设置主题 [一套配色方案]
opt.termguicolors = true -- 启用终端GUI颜色
opt.termguicolors = true -- 启用24-bit真色彩
opt.number = true -- 开启行号显示
opt.relativenumber = true -- 开启相对行号显示
opt.signcolumn = "auto" -- 自动显示左侧符号列 用于显示错误和git标记 yes/no
opt.cursorline = true -- 光标行高亮
opt.wrap = false -- 禁用自动换行
opt.title = true -- 显示窗口标题
opt.scrolloff = 4 -- 上下边界滚动边距 光标在顶/低部时自动保留至少4行距离 默认:0
opt.sidescrolloff = 4 -- 同上 光标左右滚动预留4列距离 默认:0
-- opt.background = 'dark'			            -- 告诉nvim背景颜色为深色还是亮色
-- opt.colorcolumn = '120'			            -- 显示第120列参考线
-- opt.showmode = false				        -- 设置是否显示底部模式提示如：-- INSERT -- 等

-- ----- 搜索相关 ----- --
opt.ignorecase = true -- 忽略大小写搜索 搜索时不区分大小写 默认:false
opt.smartcase = true -- 智能大小写搜索 有大写时则大小写敏感 默认:false
opt.hlsearch = true -- 高亮搜索结果 默认:false
opt.incsearch = true -- 即时高亮搜索结果 默认:false

-- ----- 缩进相关 ----- --
vim.b.did_indent = 0
opt.autoindent = true -- 自动缩进 继承上一行缩进 默认:true
opt.smartindent = true -- 智能缩进 根据代码结构自动缩进 默认:false
opt.breakindent = true -- 被断行的内容对齐缩进
opt.expandtab = true -- Tab键缩时的实际Tab宽度
opt.shiftwidth = 4 -- 自动缩进宽度4个空格
opt.tabstop = 4 -- Tab键缩进宽度4个空格
opt.softtabstop = 4 -- Inter模式下 tab/退格宽度

-- ----- 代码折叠 ----- --
opt.foldenable = true -- 开启默认折叠功能
opt.foldmethod = "expr" -- 设置缩进方式 基于表达式折叠
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()" -- 指定表达式折叠时调用的函数
opt.foldlevel = 99 -- 定义文件打开时要展开的层级
opt.foldlevelstart = 99 -- 定义首次打开新文件时展开的层级 配合foldevel
-- opt.foldcolumn = '1'                        -- 显示左侧折叠指示列 宽度为1
-- za : 打开/关闭当前光标下折叠
-- zo : 打开当前光标下折叠
-- zc : 关闭当前光标下折叠
-- zR : 递归打开所有折叠
-- zM : 递归关闭所有折叠

-- ----- 分屏方向 ----- --
opt.splitright = true -- 垂直分割窗口时向有分割
opt.splitbelow = true -- 水平分割窗口时向下分割

-- ----- 文件编码 ----- --
opt.fileencoding = "utf-8" -- 文件保存编码格式

-- ----- 性能配置 ----- --
opt.swapfile = false -- 禁用Vim的Swp文件
opt.backup = false -- 不生成bak备份文件
-- opt.timeoutlen = 500                       -- 映射键的超时时间 毫秒
-- opt.updatetime = 300                       -- 写入swap文件等时间的触发延迟时间 触发插件动作的时间

-- 鼠标
opt.mouse = "a" -- 启用鼠标控制

-- 系统剪切板
opt.clipboard:append("unnamedplus") -- 使用系统剪切板

-- ----- 其他 ----- --
opt.completeopt = { "menu", "menuone", "noselect" } -- 控制补全菜单行为 显示菜单、只有一个选项也显示、不自动选择

require('config.options')
require('config.keymaps')
require('config.diagnostics')
require('config.lazy')


-- 设置在虚拟环境下安装的pynvim包目录
vim.g.python3_host_prog = vim.fn.expand("~/.venvs/nvim/bin/python3")



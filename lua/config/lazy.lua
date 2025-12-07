-- ----- Bootstrap lazy.nvim ----- --

-- 获取neovim的数据路径并和"/lazy/lazy.nvim"拼接
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

-- 判读lazy是否下载 如果没有下载则通过git clone 下载lazy.vim到上面指定的lazypath目录
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end

-- 将Lazy的安装路径添加到neovim运行时环境变量的最前面
vim.opt.rtp:prepend(lazypath)










-- ----- [Lazy 的核显配置] lazy config  ----- --
require("lazy").setup({

  -- 此配置项配置通过Lazy管理的插件
  -- 可以是：插件名字符串、配置表对象、配置表对象import导入文件夹
  spec = {
    { import = "plugins" },                 -- 通过配置表对象import属性指定文件夹导入配置
  },

  -- 设置所有插件的默认行为
  defaults = {
    -- lazy = true                          -- 设置所有插件默认懒加载
  },

  -- 定义Lazy首次启动和插件安装后自动执行的操作
  install = {
    import = true,                          -- 如果有插件在配置里声明了还没安装 lazy就会自动安装
    colorscheme = { "habamax" }             -- 首次安装插件后自动切换主题 [多个主题参数时从前向后依次加载]
  },

  -- automatically check for plugin updates 
  checker = {
    enabled = true,                         -- 开启插件更新检测 
    notify = true,                          -- 开启检查到更新的消息通知
  },

  -- 设置neovim配置文件被修改后lazy自动检查并重新加载
  change_detection = {
    enabled = true,                         -- 开启自动检测
    notify = false,                         -- 关闭检测后的消息通知
  },

  -- 设置lazy的窗口UI样式
  ui = {
        -- border = "rounded"                  -- 设置圆角
  },

  -- 带了解
  performance = {
    -- runtimepath配置 运行时配置
    rtp = {
            -- 禁用neovim自带的一些不必要插件 以提高速度
            disabled_plugins = { "gzip", "tarPlugin", "tohtml", "tutor", "zipPlugin" }
    }
  }

})

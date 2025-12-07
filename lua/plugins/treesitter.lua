return {

	-- treesitter 代码高亮插件
	{
		"nvim-treesitter/nvim-treesitter", -- 插件仓库地址名
		build = ":TSUpdate", -- 安装更新插件后自动执行此命令
		-- event = {...}                                              -- 配置延迟加载 懒加载
		-- dependencis = {...}                                        -- 配置依赖的插件 [优先加载]

		-- 配置当前插件内置配置
		config = function()
			require("nvim-treesitter.configs").setup({

				-- 配置默认自动安装的语言解析器
				ensure_installed = { "lua", "python", "javascript", "typescript", "html", "css", "scss", "json", "vue" },

				-- 配置语法高亮规则
				highlight = {
					enable = true,
					-- disable = {"c","rust"},                              -- 要禁用规则的语言
					aditional_vim_regex_highlighting = false, -- 设置是否启用对treesitter不支持的语言启用系统高亮规则
				},

				-- 语法缩进配置 [部分语言不支持]
				indent = {
					enable = true,
				},

				-- 基于树状结构的代码折叠
				folding = {
					enable = true,
					disable = { "html", "vue" },
				},

				-- 自动闭合标签 如HTML XML JSX [依赖Windwp/nvim-ts-autotag插件]
				-- autotag = { enable = true, }
			})
		end,

		-- 命令
		-- :TSInstall <language>       [安装指定语言的解析器]
		-- :TSUpdate                   [更新所有已安装的解析器]
		-- :TSUninstall <language>     [卸载指定语言的解析器]
		-- :TSInstallInfo              [查看安装列表]
		-- :TSBufDisable highlight     [开启treesitter高亮]
		-- :TSBufEnable highlight      [关闭treesitter高亮]
	},
}

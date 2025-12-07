return {

	-- mason补全包桥接插件
	{
		"zapling/mason-conform.nvim",
		event = { "VeryLazy" },
		dependencies = { "williamboman/mason.nvim", "stevearc/conform.nvim" },
		config = function()
			require("mason-conform").setup({})
		end,
	},

	-- conform 补全管理器插件配置
	{
		"stevearc/conform.nvim",

		event = { "BufWritePre" },

		cmd = { "ConformInfo" },

		keys = {
			{
				"<leader>cf",
				function()
					require("conform").format({ async = true })
				end,
				mode = { "n", "v" },
				desc = "Format buffer",
			},
		},

		opts = {

			-- 设置不同语言的对应格式化工具映射
			formatters_by_ft = {
				--Lua
				lua = { "stylua" },

				--Web technologies
				javascript = { "prettier" },
				typescript = { "prettier" },
				javascriptreact = { "prettier" },
				typescriptreact = { "prettier" },
				json = { "prettier" },
				jsonc = { "prettier" },
				yaml = { "prettier" },
				markdown = { "prettier" },
				html = { "prettier" },
				css = { "prettier" },
				scss = { "prettier" },

				-- Python
				-- 先isort整理import --> 在black格式化
				python = { "isort", "black" },

				-- Shell
				sh = { "shfmt" },
				bash = { "shfmt" },
			},

			-- 配置调用 conform.format() 时使用的默认选项
			default_format_opts = {
				-- 开启lsp格式化("fallback"作为备用格式化选择) 无其他可用格式化程序时使用
				lsp_format = "fallback",
			},

			-- 开启保存时格式化
			-- 并配置保存时抵用 conform.format() 时使用的默认选项
			format_on_save = {
				lsp_format = "fallback",
				timeout_ms = 500,
			},

			-- 开启格式化报错通知
			notify_on_error = true,
		},

		-- init钩子: 在插件真正加载前执行
		init = function()
			-- 把vim提供的formatexpr内置格式化工具指向conform的formatexpr()
			-- 效果时：当执行formatexpr时会调用conform的formatexpr, 比如执行gq或gw快捷键时。
			vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
		end,
	},

	-- ----- 代码格式化命令/API
	--
	-- 命令
	-- gq ：此快捷键格式化选择块或当前行
	-- =  ：此快捷键和上面类似知识实现方式不同
	-- gg=G ：格式化整改buf代码
	-- ConformInfo ：格式化插件conform提供的调试/信息命令
	--
	-- API接口
	-- vim.lsp.buf.format() ：基于当前LSP语言服务格式化当前buf代码
	-- require("conform").format() ：conform提供的格式化API
}

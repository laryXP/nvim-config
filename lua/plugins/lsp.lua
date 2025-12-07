return {

	-- ======= Mason: 安装管理 ======= --
	{
		"williamboman/mason.nvim",

		event = "VeryLazy",

		opts = {
			ui = { icons = { package_installed = "✓", package_pending = "➜", package_uninstalled = "✗" } },
		},
	},

	-- ======= blink.cmp: 补全支持 ======= --
	{
		"saghen/blink.cmp",

		version = "1.*",

		event = "InsertEnter",

		dependencies = {
			"rafamadriz/friendly-snippets",
		},

		opts = {
			keymap = { preset = "super-tab" },
			sources = { default = { "lsp", "path", "snippets", "buffer" } },
			-- appearance = { nerd_font_variant = "mono" },
			completion = { documentation = { auto_show = true } }, -- 光标悬停显示帮助文档
		},
	},

	-- ======= Mason-Lspconfig: 配置桥接 ======= --
	{
		"williamboman/mason-lspconfig.nvim",

		event = "VeryLazy",

		dependencies = { "williamboman/mason.nvim", "saghen/blink.cmp", "neovim/nvim-lspconfig" },

		opts = {
			-- 设置自动安装服务列表
			ensure_installed = { "lua_ls", "pyright", "ts_ls", "html", "cssls", "jsonls", "vue_ls" },

			-- 确保安装后自动通过 vim.lsp.enable() 启用
			automatic_enable = true,
		},

		config = function(_, opts)
			local caps = require("blink.cmp").get_lsp_capabilities()

			-- 全局统一配置 capabilities
			vim.lsp.config("*", {
				capabilities = caps,
				root_markers = { ".git" },
			})

			-- ----- Lua配置 ----- --
			vim.lsp.config("lua_ls", {

				root_markers = {
					".luarc.json",
					".luarc.jsonc",
					".luacheckrc",
					".stylua.toml",
					"stylua.toml",
					"selene.toml",
					"selene.yml",
					".git",
				},

				-- 语言服务的内部配置
				settings = {
					Lua = {
						diagnostics = { globals = { "vim", "Snacks" } },
					},
				},
			})

			-- ----- Ts配置 ----- --
			-- 解决ts_ls语言服务识别项目根目录问题，(源码了解)
			vim.lsp.config("ts_ls", {

				-- root_markers = { "package.json", ".git" },

				root_dir = function(bufnr, on_dir)
					local root_markers = {
						"package.json",
						".git",
						"package-lock.json",
						"yarn.lock",
						"pnpm-lock.yaml",
						"bun.lockb",
						"bun.lock",
					}
					root_markers = vim.fn.has("nvim-0.11.3") == 1 and { root_markers, { ".git" } }
						or vim.list_extend(root_markers, { ".git" })

					local project_root = vim.fs.root(bufnr, root_markers) or vim.fn.getcwd()
					on_dir(project_root)
				end,

				settings = {
					Javascript = {
						diagnostics = { globals = { "vim" } },
					},
				},
			})

			-- 避免各语言服务的配置未被加载前启动
			-- 等所有语言的配置都加载完成后在启动mason-lspconfig并执行opts配置项
			-- opts配置项中的automatic_enable=ture会执行vim.lsp.enable(name)
			require("mason-lspconfig").setup(opts)

			-- 临时措施 解决snacks的indent模块首个buffer不显示缩进参考线问题
			-- local enabled = false
			-- if not enabled then
			--     require("snacks").indent.enable(0)
			--     enabled = true
			-- end
		end,

		-- ----- 插件命令与模块属性 ----- --
		--
		-- 命令
		--
		--
		-- 模块
		-- .get_installed_servers()     返回通过Mason安装并且被mason-lspconfig识别为LSP服务器
		--
		-- 用法：:Lua print(vim.inspect(require("mason-lspconfig").get_installed_servers()))

		-- Lsp相关命令和模块属性方法
		--
		-- 命令
		-- LspStar <server_name>    手动启动指定服务 如:LspStart lua_ls
		-- LspInfo                  查看Lsp配置信息
		-- LspStop <server_name>    手动关闭指定服务
		--
		-- 模块
		-- .get_available_servers()     列出当前会话中lspconfig模块已经注册的服务器配置名
		-- vim.lsp.buf.format()         调用lsp接口API提供格式化 基于语言服务
		--
		-- 用法：:Lua print(vim.inspect(require(lspconfig.util).get_available_servers()))
		-- 用法：:Lua vim.lsp.buf.format()
	},
}

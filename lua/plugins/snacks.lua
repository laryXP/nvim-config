return {

	{
		"folke/snacks.nvim",

		dependencies = { "nvim-treesitter/nvim-treesitter" },

		priority = 1000,

		lazy = false,

		opts = {
			image = { enabled = false },
			explorer = { enabled = true },
			picker = { enabled = true },
			input = { enabled = true },
			notifier = { enabled = true, timeout = 3000 },
			indent = { enabled = true },
			terminal = { enabled = true },
			-- 其他模块按需启用
			bigfile = { enabled = false },
			dashboard = { enabled = false },
			quickfile = { enabled = false },
			scope = { enabled = false },
			scroll = { enabled = false },
			statuscolumn = { enabled = false },
			words = { enabled = false },
			styles = {
				enabled = false,
				notification = {
					-- wo = { wrap = true } -- Wrap notifications
				},
			},
		},

		keys = {
			-- 文件 & 搜索
			{
				"<leader>ff",
				function()
					Snacks.picker.files()
				end,
				desc = "Find Files",
			},
			{
				"<leader>fr",
				function()
					Snacks.picker.recent()
				end,
				desc = "Recent Files",
			},
			{
				"<leader>fb",
				function()
					Snacks.picker.buffers()
				end,
				desc = "Buffers",
			},
			{
				"<leader>fm",
				function()
					Snacks.picker.files({ cwd = Snacks.git.get_root() })
				end,
				desc = "git root directory",
			},

			-- {
			-- 	"<leader>fc",
			-- 	function()
			-- 		Snacks.picker.files({ cwd = vim.fn.stdpath("config") })
			-- 	end,
			-- 	desc = "Find Config",
			-- },

			-- Git
			{
				"<leader>gs",
				function()
					Snacks.picker.git_status()
				end,
				desc = "Git Status",
			},
			{
				"<leader>gl",
				function()
					Snacks.picker.git_log()
				end,
				desc = "Git Log",
			},
			{
				"<leader>gb",
				function()
					Snacks.picker.git_branches()
				end,
				desc = "Git Branches",
			},

			-- Grep & Search
			{
				"<leader>?",
				function()
					Snacks.picker.grep()
				end,
				desc = "Grep",
			},
			{
				"<leader>sw",
				function()
					Snacks.picker.grep_word()
				end,
				desc = "Search Word",
				mode = { "n", "x" },
			},
			{
				"<leader>sl",
				function()
					Snacks.picker.lines()
				end,
				desc = "Grep Lines",
			},
			{
				"<leader>sh",
				function()
					Snacks.picker.help()
				end,
				desc = "Help Pages",
			},
			{
				"<leader>sk",
				function()
					Snacks.picker.keymaps()
				end,
				desc = "Keymaps",
			},

			-- LSP
			{
				"gd",
				function()
					Snacks.picker.lsp_definitions()
				end,
				desc = "Goto Definition",
			},
			{
				"gr",
				function()
					Snacks.picker.lsp_references()
				end,
				desc = "References",
			},
			{
				"gI",
				function()
					Snacks.picker.lsp_implementations()
				end,
				desc = "Goto Implementation",
			},
			{
				"<leader>ss",
				function()
					Snacks.picker.lsp_symbols()
				end,
				desc = "LSP Symbols",
			},

			-- UI & 工具
			{
				"<leader>t",
				function()
					Snacks.explorer()
				end,
				desc = "File Explorer",
			},
			{
				"<leader>n",
				function()
					Snacks.notifier.show_history()
				end,
				desc = "Notification History",
			},
			{
				"<leader>/",
				function()
					Snacks.terminal()
				end,
				desc = "Toggle Terminal",
			},
			{
				"<leader>z",
				function()
					Snacks.zen.zoom()
				end,
				desc = "Zen Mode",
			},
		},

		init = function()
			vim.api.nvim_create_autocmd("User", {
				pattern = "VeryLazy",
				callback = function()
					-- snacks debug
					_G.dd = Snacks.debug.inspect
					_G.bt = Snacks.debug.backtrace

					vim._print = function(_, ...)
						_G.dd(...)
					end

					-- toggle
					Snacks.toggle.option("spell", { name = "Spelling" }):map("<leader>us")
					Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
					Snacks.toggle.diagnostics():map("<leader>ud")
					Snacks.toggle.line_number():map("<leader>ul")

					-- 首个buffer缩进线加载
					for _, buf in ipairs(vim.api.nvim_list_bufs()) do
						if vim.api.nvim_buf_is_loaded(buf) then
							Snacks.indent.enable(buf)
						end
					end
				end,
			})
		end,
	},
}

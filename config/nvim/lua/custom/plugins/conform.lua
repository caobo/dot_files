local M = { "stevearc/conform.nvim" }

M.event = { "BufReadPre", "BufNewFile" }

M.cmd = { "ConformInfo" }

M.keys = {
	{
		"<leader>mm",
		function()
			require("conform").format({ async = true, lsp_format = "fallback" })
		end,
		mode = { "n", "v" },
		desc = "Format buffer",
	},
}

M.opts = {
	formatters_by_ft = {
		python = { "ruff_format", "ruff_organize_imports" },
		lua = { "stylua" },
		tex = { "tex-fmt" },
		plaintex = { "tex-fmt" },
		bib = { "tex-fmt" },
		c = { "clang_format" },
		cpp = { "clang_format" },
	},
	-- 保存时自动格式化（不想要就删掉这段）
	format_on_save = {
		timeout_ms = 1000,
		lsp_format = "fallback", -- 没有 formatter 时回退到 LSP 格式化
	},
}

return M

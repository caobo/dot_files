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
		sh = { "shfmt" },
		bash = { "shfmt" },
		zsh = { "shfmt" },
		dash = { "shfmt" },
	},

	format_on_save = {
		timeout_ms = 1000,
		lsp_format = "fallback", -- 没有 formatter 时回退到 LSP 格式化
	},

	formatters = {
		-- 关键：为 zsh 指定方言，否则 shfmt 可能按 POSIX 处理
		prepend_args = function(_, ctx)
			if vim.bo[ctx.buf].filetype == "zsh" then
				return { "-ln", "zsh" }
			end
			return {}
		end,
	},
}

return M

local M = { "neovim/nvim-lspconfig" }

M.event = { "BufReadPre", "BufNewFile" }
M.cmd = "Mason"

M.dependencies = {
	-- Automatically install LSPs to stdpath for neovim
	"mason-org/mason.nvim",
	"mason-org/mason-lspconfig.nvim",
	"mason-org/mason-lspconfig.nvim",
	"WhoIsSethDaniel/mason-tool-installer.nvim",
	-- Useful status updates for LSP
	-- NOTE: `opts = {}` is the same as calling `require('fidget').setup({})`
	{
		"j-hui/fidget.nvim",
		opts = {},
	},
	-- Additional lua configuration, makes nvim stuff amazing!
}

function M.config()
	-- installed lsp servers
	local lsp_servers = { "lua_ls", "texlab", "pyright", "bashls", "clangd", "rust_analyzer", "gopls" }

	vim.lsp.config("lua_ls", {
		settings = {
			Lua = {
				runtime = {
					version = "LuaJIT",
				},
				diagnostics = {
					globals = { "vim" },
				},
				workspace = {
					library = {
						vim.env.VIMRUNTIME,
					},
				},
			},
		},
	})

	vim.lsp.config("texlab", {
		settings = {
			texlab = {
				build = {
					args = {},
					onSave = true,
				},
				chktex = {
					onEdit = true,
					onOpenAndSave = true,
				},
				latexindent = {
					args = { "-l" },
				},
			},
		},
	})

	vim.lsp.config("bashls", {
		filetypes = { "bash", "sh", "zsh", "dash" },
		-- 如果 bashls 内置了 shfmt 支持，也可以通过 settings 传递参数
		settings = {
			bashIde = {
				shfmt = {
					simplifyCode = true,
					caseIndent = true,
				},
			},
		},
	})

	for _, server in ipairs(lsp_servers) do
		vim.lsp.config(server, {
			exit_timeout = 2000,
		})
		vim.lsp.enable(server)
	end

	require("lazydev").setup()

	require("mason").setup()

	-- ask mason to install linters and formatters
	vim.list_extend(lsp_servers, {
		"stylua",
		"ruff",
		"tex-fmt",
		"shfmt",
	})

	require("mason-lspconfig").setup({
		ensure_installed = {},
		automatic_installation = true,
	})

	require("mason-tool-installer").setup({
		ensure_installed = lsp_servers,
		-- 开启对 mason-lspconfig 命名约定的支持（例如使用 "lua_ls" 而非其 Mason 包名）
		integrations = {
			["mason-lspconfig"] = true,
		},
		run_on_start = true, -- 启动时自动检查并安装缺失的工具
	})
end

return M

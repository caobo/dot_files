local M = { "neovim/nvim-lspconfig" }

M.event = { "BufReadPre", "BufNewFile" }
M.cmd = "Mason"

M.dependencies = {
	-- Automatically install LSPs to stdpath for neovim
	"mason-org/mason.nvim",
	"mason-org/mason-lspconfig.nvim",
	"WhoIsSethDaniel/mason-tool-installer.nvim",
	-- Useful status updates for LSP
	{
		"j-hui/fidget.nvim",
		opts = {},
	},
	-- Additional lua configuration, makes nvim stuff amazing!
	{
		"folke/lazydev.nvim",
		ft = "lua",
		opts = {
			library = {
				{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
			},
		},
	},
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
		vim.lsp.config(server, { exit_timeout = 2000 })
	end

	-- require("lazydev").setup()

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
	})

	require("mason-tool-installer").setup({
		ensure_installed = lsp_servers,
		integrations = {
			["mason-lspconfig"] = true,
		},
		run_on_start = true,
	})

	for _, server in ipairs(lsp_servers) do
		vim.lsp.enable(server)
	end
end

return M

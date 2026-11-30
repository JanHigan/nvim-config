return {
	{
		"mason-org/mason.nvim",
		opts = {},
	},
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = { "mason-org/mason.nvim" },
		opts = {
			ensure_installed = {
				"lua-language-server",
				"stylua",
				"prettier",
				"basedpyright",
				"ruff",
				"clangd",
				"clang-format",
			},
		},
	},
	{
		"neovim/nvim-lspconfig",
		dependencies = { "mason-org/mason.nvim" },
		config = function()
			vim.lsp.config("lua_ls", {
				settings = {
					Lua = {
						runtime = { version = "LuaJIT" },
						diagnostics = {
							globals = { "vim" },
						},
						workspace = {
							library = vim.api.nvim_get_runtime_file("", true),
							checkThirdParty = false,
						},
					},
				},
			})

			vim.lsp.enable({ "basedpyright", "ruff", "lua_ls", "clangd" })
		end,
	},
}

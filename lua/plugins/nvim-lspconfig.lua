local lsp_diagnostics = require("config.lsp.diagnostics")
local lsp_servers = require("config.lsp.servers")

return {
	"neovim/nvim-lspconfig",
	dependencies = {
		{ "williamboman/mason.nvim", opts = {} },
		{ "j-hui/fidget.nvim", opts = {} },
		"saghen/blink.cmp",
	},
	config = function()
		vim.api.nvim_create_autocmd("LspAttach", {
			group = vim.api.nvim_create_augroup("config-lsp-keymaps", { clear = true }),
			callback = function(event)
				local opts = { buffer = event.buf }
				vim.keymap.set(
					{ "n", "x" },
					"<leader>ca",
					vim.lsp.buf.code_action,
					vim.tbl_extend("force", opts, { desc = "LSP: Code Action" })
				)
				vim.keymap.set(
					"n",
					"<leader>cr",
					vim.lsp.buf.rename,
					vim.tbl_extend("force", opts, { desc = "LSP: Rename" })
				)

				local client = vim.lsp.get_client_by_id(event.data.client_id)
				if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_inlayHint, event.buf) then
					vim.keymap.set("n", "<leader>th", function()
						local filter = { bufnr = event.buf }
						vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled(filter), filter)
					end, vim.tbl_extend("force", opts, { desc = "LSP: Toggle Inlay Hints" }))
				end
			end,
		})
		lsp_diagnostics.setup()

		local capabilities = require("blink.cmp").get_lsp_capabilities()
		lsp_servers.setup(capabilities)
	end,
}

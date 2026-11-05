require("config.languages.types")

---@type LanguageConfig
local language = {
	lsp = {},
	formatters = {
		markdown = { "prettierd", "prettier", stop_after_first = true },
	},
	linters = {
		markdown = { "markdownlint" },
	},
}

return language

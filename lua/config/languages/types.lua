---@alias LanguageFormatters { [integer]: string, stop_after_first?: boolean }
---@alias LanguageConfig { lsp: table<string, table>, formatters: table<string, LanguageFormatters>, linters: table<string, string[]> }

return {}

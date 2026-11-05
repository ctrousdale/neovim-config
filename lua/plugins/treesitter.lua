local function parser_install_dir()
	local site = vim.fn.stdpath("data") .. "/site"
	local parser_dir = site .. "/parser"
	local entries = vim.uv.fs_scandir(parser_dir)
	if entries then
		while true do
			local name, kind = vim.uv.fs_scandir_next(entries)
			if not name then
				break
			end
			if kind == "link" and name:match("%.so$") then
				local target = vim.uv.fs_realpath(parser_dir .. "/" .. name)
				if target and target:match("^/nix/store/") then
					-- Keep :TSUpdate and :TSUninstall away from Home Manager's links.
					-- Explicit :TSInstall uses this separate, higher-priority directory.
					return vim.fn.stdpath("data") .. "/treesitter"
				end
			end
		end
	end
	return site
end

return {
	"nvim-treesitter/nvim-treesitter",
	lazy = false,
	build = ":TSUpdate",
	config = function()
		require("nvim-treesitter").setup({ install_dir = parser_install_dir() })

		vim.api.nvim_create_autocmd("FileType", {
			group = vim.api.nvim_create_augroup("TreesitterHighlight", { clear = true }),
			callback = function(event)
				if vim.bo[event.buf].indentexpr == "v:lua.require'nvim-treesitter'.indentexpr()" then
					vim.bo[event.buf].indentexpr = ""
				end
				local lang = vim.treesitter.language.get_lang(event.match) or event.match
				if not pcall(vim.treesitter.start, event.buf, lang) then
					return
				end

				if lang == "ruby" then
					-- Ruby's indentation relies on the legacy syntax engine.
					vim.bo[event.buf].syntax = "ON"
					return
				end

				local ok, query = pcall(vim.treesitter.query.get, lang, "indents")
				if ok and query then
					vim.bo[event.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				end
			end,
		})
	end,
}

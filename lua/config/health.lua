--[[
--
-- This file is not required for your own configuration,
-- but helps people determine if their system is setup correctly.
--
--]]

local check_version = function()
	local verstr = tostring(vim.version())
	local v = vim.version()
	if v.major > 0 or (v.major == 0 and v.minor >= 12) then
		vim.health.ok(string.format("Neovim version is: '%s'", verstr))
	else
		vim.health.error(string.format("Neovim >= 0.12 is required. Current: '%s'", verstr))
	end
end

local check_external_reqs = function()
	-- Basic utils: `git`, `make`, `unzip`
	for _, exe in ipairs({ "git", "make", "unzip", "rg" }) do
		local is_executable = vim.fn.executable(exe) == 1
		if is_executable then
			vim.health.ok(string.format("Found executable: '%s'", exe))
		else
			vim.health.warn(string.format("Could not find executable: '%s'", exe))
		end
	end

	return true
end
local check_language_tools = function()
	vim.health.start("Language tools")
	local mason_bin = vim.fn.stdpath("data") .. "/mason/bin/"
	local tools = {
		{ "Lua LSP", "lua-language-server" },
		{ "Python LSP", "basedpyright-langserver" },
		{ "Shell LSP", "bash-language-server" },
		{ "Nix LSP", "nixd" },
		{ "C# LSP", "Microsoft.CodeAnalysis.LanguageServer", "roslyn-language-server" },
		{ "Docker LSP", "docker-language-server" },
		{ "Docker Compose LSP", "docker-compose-langserver" },
		{ "Tailwind CSS LSP", "tailwindcss-language-server" },
		{ "Typst LSP", "tinymist" },
		{ "Lua formatter", "stylua" },
		{ "Python formatter and linter", "ruff" },
		{ "Shell formatter", "beautysh" },
		{ "Shell linter", "shellcheck" },
		{ "Nix formatter", "alejandra" },
		{ "C# formatter", "csharpier" },
		{ "Web and Markdown formatter", "prettierd", "prettier" },
		{ "Markdown linter", "markdownlint" },
		{ "Typst formatter", "typstyle" },
	}

	for _, tool in ipairs(tools) do
		local found
		for i = 2, #tool do
			local exe = tool[i]
			if vim.fn.executable(exe) == 1 then
				found = exe
				break
			elseif vim.fn.executable(mason_bin .. exe) == 1 then
				found = exe .. " (Mason bin; available on PATH after Mason setup)"
				break
			end
		end
		if found then
			vim.health.ok(tool[1] .. ": " .. found)
		else
			vim.health.warn(tool[1] .. " not found: " .. table.concat(tool, " or ", 2))
		end
	end
end

return {
	check = function()
		vim.health.start("Neovim configuration")

		vim.health.info([[Missing language tools are only relevant for languages you use.
  Nix users can install tools through Home Manager; elsewhere, use Mason or your
  system package manager. Mason adds its bin directory to PATH after setup.]])

		local uv = vim.uv or vim.loop
		vim.health.info("System Information: " .. vim.inspect(uv.os_uname()))

		check_version()
		check_external_reqs()
		check_language_tools()
	end,
}

-- [[ Install `lazy.nvim` plugin manager ]]
--    See `:help lazy.nvim.txt` or https://github.com/folke/lazy.nvim for more info
local uv = vim.uv
local lazyroot = vim.fn.stdpath("data") .. "/lazy"
local lazypath = lazyroot .. "/lazy.nvim"
if not uv.fs_lstat(lazypath) then
	-- Use the same active lockfile as lazy.nvim, including Home Manager's symlink.
	local lockpath = vim.fn.stdpath("config") .. "/lazy-lock.json"
	local file = assert(io.open(lockpath, "rb"))
	local contents, read_error = file:read("*a")
	file:close()
	assert(contents, read_error)
	local ok, lock = pcall(vim.json.decode, contents)
	if not ok then
		error("Error decoding " .. lockpath .. ": " .. lock)
	end
	local entry = type(lock) == "table" and lock["lazy.nvim"]
	local commit = type(entry) == "table" and entry.commit
	if type(commit) ~= "string" or #commit ~= 40 or not commit:match("^%x+$") then
		error(lockpath .. ' must contain a full Git commit hash in ["lazy.nvim"].commit')
	end

	-- Keep incomplete checkouts outside the plugin root so a failure can be retried.
	vim.fn.mkdir(lazyroot, "p")
	local staging = assert(uv.fs_mkdtemp(lazyroot .. "-bootstrap.XXXXXX"))
	local function git(command, ...)
		local result = vim.system({ "git", command, ... }, { cwd = staging, text = true }):wait()
		if result.code ~= 0 then
			error(("git %s failed:\n%s"):format(command, result.stderr))
		end
	end
	local installed, err = pcall(function()
		git(
			"clone",
			"--origin=origin",
			"--no-checkout",
			"--filter=blob:none",
			"https://github.com/folke/lazy.nvim.git",
			"."
		)
		git("checkout", "--detach", commit)
		assert(uv.fs_rename(staging, lazypath))
	end)
	if not installed then
		vim.fn.delete(staging, "rf")
		error("Error bootstrapping lazy.nvim:\n" .. err)
	end
end

vim.opt.rtp:prepend(lazypath)

-- vim: ts=2 sts=2 sw=2 et

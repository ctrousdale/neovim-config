return { -- Collection of various small independent plugins/modules
	"echasnovski/mini.nvim",
	keys = {
		{
			"<leader>ms",
			function()
				require("mini.sessions").select("read")
			end,
			desc = "[S]essions: [S]elect/load",
		},
		{
			"<leader>mw",
			function()
				local name = vim.fn.input("Session name: ")
				if name ~= "" then
					require("mini.sessions").write(name, { force = true })
				end
			end,
			desc = "[S]essions: [W]rite",
		},
		{
			"<leader>md",
			function()
				require("mini.sessions").select("delete")
			end,
			desc = "[S]essions: [D]elete",
		},
	},
	config = function()
		-- Better Around/Inside textobjects
		require("mini.ai").setup({ n_lines = 500 })

		-- Save named, global Neovim sessions outside project directories. This
		-- complements tmux-resurrect: tmux restores panes and working directories,
		-- while these sessions restore Neovim buffers, tabs, and splits.
		local sessions = require("mini.sessions")
		sessions.setup({
			autoread = false,
			autowrite = true,
			file = "",
		})

		local statusline = require("mini.statusline")
		statusline.setup({ use_icons = vim.g.have_nerd_font })

		---@diagnostic disable-next-line: duplicate-set-field
		statusline.section_location = function()
			return "%2l:%-2v"
		end
	end,
}

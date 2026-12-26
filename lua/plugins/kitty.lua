return {
	{
		"knubie/vim-kitty-navigator",
		build = "ln -f ./*.py ~/.config/kitty/",
		cond = vim.env.TERM == "xterm-kitty" and not vim.g.neovide,
	},
	{
		"mikesmithgh/kitty-scrollback.nvim",
		cond = vim.env.TERM == "xterm-kitty" and not vim.g.neovide,
		lazy = true,
		cmd = {
			"KittyScrollbackGenerateKittens",
			"KittyScrollbackCheckHealth",
			"KittyScrollbackGenerateCommandLineEditing",
		},
		event = { "User KittyScrollbackLaunch" },
		version = "*", -- latest stable version, may have breaking changes if major version changed
		-- version = '^6.0.0', -- pin major version, include fixes and features that do not have breaking changes
		config = function()
			require("kitty-scrollback").setup({
				-- first element without a key = global config, applies to every kitten
				{
					-- plain `y` must not open the paste window
					paste_window = { yank_register_enabled = false },
					callbacks = {
						after_ready = function()
							vim.opt_local.relativenumber = true
							vim.opt_local.number = true
							vim.opt_local.signcolumn = "number"

							-- yank -> system clipboard (clipboard=unnamedplus) -> back to the shell
							vim.api.nvim_create_autocmd("TextYankPost", {
								group = vim.api.nvim_create_augroup("KsbYankAndQuit", { clear = true }),
								callback = function()
									local ev = vim.v.event
									if ev.operator == "y" and ev.regname == "" then
										vim.defer_fn(require("kitty-scrollback.api").quit_all, 0)
									end
								end,
							})
						end,
					},
				},
			})
		end,
	},
}

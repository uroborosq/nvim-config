return {
	{
		"knubie/vim-kitty-navigator",
		build = "ln -f ./*.py ~/.config/kitty/",
		cond = vim.env.TERM == "xterm-kitty" and not vim.g.neovide,
		init = function()
			-- Colemak-DH: Standardbelegung <C-h/j/k/l> abschalten, stattdessen <C-m/n/e/i>
			vim.g.kitty_navigator_no_mappings = 1
		end,
		config = function()
			local set = vim.keymap.set
			set("n", "<C-m>", "<cmd>KittyNavigateLeft<cr>", { silent = true, desc = "Zum linken Fenster" })
			set("n", "<C-n>", "<cmd>KittyNavigateDown<cr>", { silent = true, desc = "Zum unteren Fenster" })
			set("n", "<C-e>", "<cmd>KittyNavigateUp<cr>", { silent = true, desc = "Zum oberen Fenster" })
			set("n", "<C-i>", "<cmd>KittyNavigateRight<cr>", { silent = true, desc = "Zum rechten Fenster" })
			-- <C-m>/<CR> und <C-i>/<Tab> sind nur getrennt, wenn beide belegt sind
			-- (maparg("<Tab>") liefert auch die <C-i>-Belegung, daher lhs direkt vergleichen)
			local mapped = {}
			for _, m in ipairs(vim.api.nvim_get_keymap("n")) do
				mapped[m.lhs] = true
			end
			if not mapped["<CR>"] then
				set("n", "<CR>", "<CR>", { desc = "Enter" })
			end
			if not mapped["<Tab>"] then
				set("n", "<Tab>", "<C-i>", { desc = "Sprungliste vorwärts" })
			end
		end,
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
				callbacks = {
					after_init = function()
						vim.opt.relativenumber = true
						vim.opt.number = true
						vim.opt.signcolumn = "number"
					end,
				},
			})
		end,
	},
}

return {
	"jedrzejboczar/toggletasks.nvim",
	lazy = true,
	keys = {
		-- group/label (no mapping)
		{ "<localleader>b", desc = "Aufgaben" },

		-- actual mappings
		{ "<localleader>br", "<Cmd>Telescope toggletasks spawn<CR>", mode = "n", desc = "Aufgabe starten", silent = true },
		{ "<localleader>bd", "<Cmd>Telescope toggletasks select<CR>", mode = "n", desc = "Aufgabe auswählen", silent = true },
		{ "<localleader>bf", "<Cmd>Telescope toggletasks edit<CR>", mode = "n", desc = "Aufgabenkonfiguration bearbeiten", silent = true },
	},
	dependencies = {
		{ "nvim-lua/plenary.nvim" },
		{ "akinsho/toggleterm.nvim" },
		{ "nvim-telescope/telescope.nvim" },
	},
	opts = {},
}

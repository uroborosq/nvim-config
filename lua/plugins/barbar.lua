local buffer_prefix = "<leader>z"
return {
	{
		{
			"romgrk/barbar.nvim",
			dependencies = {
				"lewis6991/gitsigns.nvim", -- OPTIONAL: for git status
				"nvim-tree/nvim-web-devicons", -- OPTIONAL: for file icons
			},
			init = function()
				-- vim.g.barbar_auto_setup = false
			end,
			event = { "BufWinEnter" },
			keys = {
				{
					"<leader>zy",
					"<cmd>tabfirst | tabonly<cr>",
					desc = "Alle Tabs außer dem ersten schließen",
					silent = true,
				},
				{ "<C-W>t", "<cmd>tabclose<cr>", desc = "Tab schließen", silent = true },
				{ "]z", "<cmd>BufferNext<cr>", mode = { "n", "t" }, desc = "Nächster Puffer", silent = true },
				{ "[z", "<cmd>BufferPrevious<cr>", mode = { "n", "t" }, desc = "Vorheriger Puffer", silent = true },
				{ "<leader>d", "<cmd>BufferClose<cr>", desc = "Puffer schließen", silent = true },
				{ buffer_prefix .. "z", "<cmd>BufferPick<cr>", desc = "Puffer auswählen", silent = true },
				{ buffer_prefix .. "d", "<cmd>BufferPickDelete<cr>", desc = "Puffer zum Schließen auswählen", silent = true },
				{ "<leader>l", "<cmd>BufferRestore<cr>", desc = "Geschlossenen Puffer wiederherstellen", silent = true },
				{ buffer_prefix .. "K", "<cmd>BufferOrderByBufferName<cr>", desc = "Nach Puffername sortieren", silent = true },
				{ buffer_prefix .. "S", "<cmd>BufferOrderByDirectoryName<cr>", desc = "Nach Verzeichnis sortieren", silent = true },
				{ buffer_prefix .. "k", "<cmd>BufferOrderByName<cr>", desc = "Nach Name sortieren", silent = true },
				{ buffer_prefix .. "d", "<cmd>BufferCloseAllButCurrent<cr>", desc = "Alle anderen Puffer schließen", silent = true },
				{ buffer_prefix .. "p", "<cmd>BufferCloseBuffersRight<cr>", desc = "Puffer rechts schließen", silent = true },
				{ buffer_prefix .. "i", "<cmd>BufferCloseBuffersLeft<cr>", desc = "Puffer links schließen", silent = true },
				{ buffer_prefix .. "D", "<cmd>BufferWipeout<cr>", desc = "Puffer vollständig entfernen", silent = true },
				{ buffer_prefix .. ";", "<cmd>BufferPin<cr>", desc = "Puffer anheften", silent = true },
			},
			opts = {
				animation = false,
				-- Colemak-DH: Standardfolge (asdfjkl;gh…) nach Tastenposition übertragen
				letters = "arstneiogmkhxcdvzuywfplbjq;ARSTNEIOGMKHXCDVZUYWFPLBJQ",
			},
			version = "*",
		},
	},
}

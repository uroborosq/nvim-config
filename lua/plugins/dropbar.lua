return {
	{
		"Bekaboo/dropbar.nvim",
		-- optional, but required for fuzzy finder support
		dependencies = {
			"nvim-telescope/telescope-fzf-native.nvim",
			build = "make",
		},
		config = function()
			local dropbar_api = require("dropbar.api")
			-- Colemak-DH: Bewegung liegt auf m/n/e/i, die Fuzzy-Suche wandert von `i` auf `l`
			require("dropbar").setup({
				menu = {
					keymaps = {
						["i"] = false,
						["l"] = function()
							local menu = require("dropbar.utils").menu.get_current()
							if menu then
								menu:fuzzy_find_open()
							end
						end,
					},
				},
				fzf = {
					keymaps = {
						["<C-j>"] = false,
						["<C-k>"] = false,
						["<C-e>"] = dropbar_api.fuzzy_find_prev,
					},
				},
			})
			vim.keymap.set("n", "<Leader>o", dropbar_api.pick, { desc = "Symbol in der Winbar wählen" })
			vim.keymap.set("n", "[o", dropbar_api.goto_context_start, { desc = "Zum Anfang des aktuellen Kontexts" })
			vim.keymap.set("n", "]o", dropbar_api.select_next_context, { desc = "Nächsten Kontext auswählen" })
		end,
	},
}

return {
	{
		"sindrets/diffview.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"folke/which-key.nvim",
		},
		config = function()
			vim.opt.diffopt = {
				"internal",
				"filler",
				"closeoff",
				"algorithm:histogram",
				"indent-heuristic",
				"linematch:60",
				"inline:char",
			}

			local actions = require("diffview.actions")
			-- Colemak-DH: Bewegung liegt auf m/n/e/i; hjkl-Standardtasten der Panels umlegen
			local panel_keys = {
				{ "n", "j", false },
				{ "n", "k", false },
				{ "n", "h", false },
				{ "n", "n", actions.next_entry, { desc = "Nächster Eintrag" } },
				{ "n", "e", actions.prev_entry, { desc = "Vorheriger Eintrag" } },
				{ "n", "i", actions.select_entry, { desc = "Diff des Eintrags öffnen" } },
				{ "n", "m", actions.close_fold, { desc = "Faltung schließen" } },
			}

			require("diffview").setup({
				enhanced_diff_hl = true,
				keymaps = {
					file_panel = vim.list_extend({
						{ "n", "l", actions.listing_style, { desc = "Zwischen Listen- und Baumansicht wechseln" } },
					}, panel_keys),
					file_history_panel = vim.list_extend({
						{ "n", "l", false },
					}, panel_keys),
				},
				hooks = {
					diff_buf_win_enter = function(_, winid)
						vim.wo[winid].wrap = true
					end,
				},
			})

			require("which-key").add({
				{ "<leader>gs", ":DiffviewOpen<CR>", desc = "Diffview öffnen" },
				{ "<leader>gS", ":DiffviewClose<CR>", desc = "Diffview schließen" },
				{
					"<leader>gC",
					function()
						local lib = require("diffview.lib")
						local views = {}
						for _, view in ipairs(lib.views) do
							views[#views + 1] = view
						end
						for _, view in ipairs(views) do
							pcall(function()
								view:close()
							end)
						end
					end,
					desc = "Alle Diffview-Tabs schließen",
				},
				{ "<leader>gd", ":DiffviewFileHistory %<CR>", desc = "Dateiverlauf" },
				{ "<leader>gz", ":DiffviewOpen ", desc = "Diff mit Branch" },
				{ "<leader>gh", ":DiffviewOpen main<CR>", desc = "Diff mit main" },
				{ "<leader>gD", ":DiffviewFileHistory<CR>", desc = "Repository-Verlauf" },
			})
		end,
	},
}

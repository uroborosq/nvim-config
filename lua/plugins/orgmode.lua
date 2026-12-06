return {
	{
		"neovim/nvim-lspconfig",
		opts = function(_, _)
			vim.lsp.config("org", { filetypes = {} })
			vim.lsp.enable("org")
		end,
	},
	{
		"nvim-orgmode/orgmode",
		opts = {
			org_agenda_files = "~/docs/agenda.org",
			org_default_notes_file = "~/docs/refile.org",
			-- Colemak-DH: "innen" ist l statt i, hoch/runter ist E/N statt K/J
			mappings = {
				org = {
					org_change_date = "cld",
					org_priority_up = "clR",
					org_priority_down = "clr",
					org_todo = "clt",
					org_todo_prev = "clT",
					org_move_subtree_up = "<prefix>E",
					org_move_subtree_down = "<prefix>N",
				},
				text_objects = {
					inner_heading = "lh",
					inner_subtree = "lr",
				},
			},
		},
	},
}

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
			-- Colemak-DH: "innen" ist l statt i; <prefix>-Folgen liegen auf denselben
			-- physischen Tasten wie unter QWERTY (o→y, k→e, r→p, …)
			mappings = {
				prefix = "<Leader>y",
				global = {
					org_capture = "<prefix>d",
				},
				agenda = {
					org_agenda_open_at_point = "<prefix>y",
					org_agenda_clock_goto = "<prefix>cn",
					org_agenda_set_effort = "<prefix>cf",
					org_agenda_set_tags = "<prefix>b",
					org_agenda_deadline = "<prefix>us",
					org_agenda_schedule = "<prefix>ur",
					org_agenda_refile = "<prefix>p",
					org_agenda_add_note = "<prefix>ka",
				},
				capture = {
					org_capture_refile = "<prefix>p",
					org_capture_kill = "<prefix>e",
				},
				note = {
					org_note_kill = "<prefix>e",
				},
				org = {
					org_change_date = "cld",
					org_priority_up = "clR",
					org_priority_down = "clr",
					org_todo = "clt",
					org_todo_prev = "clT",
					org_refile = "<prefix>p",
					org_open_at_point = "<prefix>y",
					org_add_note = "<prefix>ka",
					org_set_tags_command = "<prefix>b",
					org_promote_subtree = "<r",
					org_demote_subtree = ">r",
					org_insert_heading_respect_content = "<prefix>um",
					org_insert_todo_heading = "<prefix>uB",
					org_insert_todo_heading_respect_content = "<prefix>ub",
					org_move_subtree_up = "<prefix>E",
					org_move_subtree_down = "<prefix>N",
					org_export = "<prefix>f",
					org_deadline = "<prefix>us",
					org_schedule = "<prefix>ur",
					org_time_stamp = "<prefix>u.",
					org_time_stamp_inactive = "<prefix>u!",
					org_toggle_timestamp_type = "<prefix>s!",
					org_insert_link = "<prefix>iu",
					org_store_link = "<prefix>ir",
					org_clock_in = "<prefix>cu",
					org_clock_out = "<prefix>cy",
					org_clock_cancel = "<prefix>cq",
					org_clock_goto = "<prefix>cn",
					org_set_effort = "<prefix>cf",
					org_babel_tangle = "<prefix>zb",
				},
				edit_src = {
					org_edit_src_abort = "<prefix>e",
				},
				text_objects = {
					inner_heading = "lh",
					inner_subtree = "lr",
				},
			},
		},
	},
}

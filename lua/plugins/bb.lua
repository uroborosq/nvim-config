return {
	{
		"uroborosq/bb",
		lazy = false,
		-- dir = "~/desktop/owned/bb",
		keys = {
			{
				"<leader>pp",
				"<cmd>BBPRList<cr>",
				desc = "Pull-Requests auflisten",
			},
			{
				"<leader>pu",
				"<cmd>BBPRInfo<cr>",
				desc = "Pull-Request-Details",
			},
		},
		opts = {
			-- Colemak-DH: `i` ist Bewegung nach rechts, die Aktion wandert auf `l`
			overview = {
				open_image_map = "l",
			},
			-- Colemak-DH: Standard-<leader>r…-Tasten nach Tastenposition (<leader>p…)
			pr = {
				create_map = "<leader>pD",
				create_toggle_draft_map = "<leader>pb",
				merge_map = "<leader>ph",
				close_map = "<leader>pq",
			},
			browse = { map = "<leader>pz" },
			stats = { map = "<leader>pR" },
			since_last_view = {
				diff_map = "<leader>pk",
				viewed_map = "<leader>pv",
			},
		},
	},
}

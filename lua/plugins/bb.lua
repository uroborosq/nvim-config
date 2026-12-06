return {
	{
		"uroborosq/bb",
		lazy = false,
		-- dir = "~/desktop/owned/bb",
		keys = {
			{
				"<leader>rr",
				"<cmd>BBPRList<cr>",
				desc = "Pull-Requests auflisten",
			},
			{
				"<leader>ri",
				"<cmd>BBPRInfo<cr>",
				desc = "Pull-Request-Details",
			},
		},
		opts = {
			-- Colemak-DH: `i` ist Bewegung nach rechts, die Aktion wandert auf `l`
			overview = {
				open_image_map = "l",
			},
		},
	},
}

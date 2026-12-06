return {
	{
		"max397574/better-escape.nvim",
		opts = {
			default_mappings = false,
			mappings = {
				n = {
					t = {
						t = "<C-'>",
					},
				},

				i = {
					["ш"] = {
						["ш"] = "<esc>",
					},
					-- Colemak-DH: gleiche physische Taste wie ш (früher QWERTY i)
					u = {
						u = "<esc>",
					},
				},
				t = {
					n = {
						n = false,
						e = false,
					},
					["ш"] = {
						["ш"] = "<C-\\><C-n>",
					},
					u = {
						u = "<C-\\><C-n>",
					},
				},
			},
		},
	},
}

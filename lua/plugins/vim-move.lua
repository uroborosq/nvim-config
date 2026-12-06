return {
	{
		"matze/vim-move",
		init = function()
			-- Colemak-DH: Alt+m/n/e/i statt Alt+h/j/k/l
			vim.g.move_map_keys = 0
			local map = function(mode, lhs, plug)
				vim.keymap.set(mode, lhs, plug, { remap = true, silent = true })
			end
			map("v", "<A-n>", "<Plug>MoveBlockCountLinesDown")
			map("v", "<A-e>", "<Plug>MoveBlockCountLinesUp")
			map("v", "<A-m>", "<Plug>MoveBlockLeft")
			map("v", "<A-i>", "<Plug>MoveBlockRight")
			map("n", "<A-n>", "<Plug>MoveLineDown")
			map("n", "<A-e>", "<Plug>MoveLineUp")
			map("n", "<A-m>", "<Plug>MoveCharLeft")
			map("n", "<A-i>", "<Plug>MoveCharRight")
		end,
	},
}

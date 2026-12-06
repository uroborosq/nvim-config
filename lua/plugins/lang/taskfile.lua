return {
	{
		"dasvh/taskfile.nvim",
		config = function()
			-- Colemak-DH: Standard <leader>tr nach Tastenposition
			require("taskfile").setup({ keymaps = { rerun = "<leader>bp" } })
		end,
	},
}

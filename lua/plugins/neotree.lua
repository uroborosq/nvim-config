return {
	{
		"antosha417/nvim-lsp-file-operations",
		dependencies = {
			"nvim-lua/plenary.nvim",
			-- Uncomment whichever supported plugin(s) you use
			-- "nvim-tree/nvim-tree.lua",
			"nvim-neo-tree/neo-tree.nvim",
			-- "simonmclean/triptych.nvim"
		},
		config = function()
			require("lsp-file-operations").setup()
		end,
	},
	{
		"nvim-neo-tree/neo-tree.nvim",
		dependencies = {
			{ "folke/which-key.nvim" },
			{ "s1n7ax/nvim-window-picker", version = "*" },
			"nvim-lua/plenary.nvim",
			"MunifTanjim/nui.nvim",
			"nvim-tree/nvim-web-devicons", -- optional, but recommended
		},
		config = function(_, opts)
			require("which-key").add({
				{
					"<Leader>f",
					"<cmd>Neotree filesystem float reveal toggle<cr>",
					silent = true,
					desc = "Schwebenden Dateimanager umschalten",
				},
				{
					"<Leader>y",
					"<cmd>Neotree filesystem float reveal toggle<cr>",
					silent = true,
					desc = "Schwebenden Dateimanager umschalten",
				},
				{
					"<Leader>F",
					"<cmd>Neotree filesystem left reveal toggle<cr>",
					silent = true,
					desc = "Dateimanager links umschalten",
				},
			})

			require("neo-tree").setup(opts)
		end,
		opts = {
			commands = {
				parent_or_close = function(state)
					local node = state.tree:get_node()
					if node:has_children() and node:is_expanded() then
						state.commands.toggle_node(state)
					else
						require("neo-tree.ui.renderer").focus_node(state, node:get_parent_id())
					end
				end,
				child_or_open = function(state)
					local node = state.tree:get_node()
					if node:has_children() then
						if not node:is_expanded() then -- if unexpanded, expand
							state.commands.toggle_node(state)
						else -- if expanded and has children, seleect the next child
							if node.type == "file" then
								state.commands.open(state)
							else
								require("neo-tree.ui.renderer").focus_node(state, node:get_child_ids()[1])
							end
						end
					else -- if has no children
						state.commands.open(state)
					end
				end,
			},
			window = {
				-- Colemak-DH: m/n/e/i bewegen, die verdrängten Befehle liegen auf h/k/l
				mappings = {
					m = { "parent_or_close", desc = "Zum Elternknoten / zuklappen" },
					i = { "child_or_open", desc = "Aufklappen / öffnen" },
					e = "none", -- hoch (globale Belegung)
					h = "move",
					k = "toggle_auto_expand_width",
					l = "show_file_details",
				},
			},
			-- die Quellen belegen "i" selbst (show_file_details) und überschreiben sonst window.mappings
			buffers = { window = { mappings = { i = { "child_or_open", desc = "Aufklappen / öffnen" } } } },
			git_status = { window = { mappings = { i = { "child_or_open", desc = "Aufklappen / öffnen" } } } },
			filesystem = {
				window = {
					mappings = { i = { "child_or_open", desc = "Aufklappen / öffnen" } },
					fuzzy_finder_mappings = {
						{ n = { n = "move_cursor_down", e = "move_cursor_up" } },
					},
				},
				filtered_items = {
					visible = true,
					show_hidden_count = true,
					hide_dotfiles = false,
					hide_gitignored = false,
					never_show = { ".vscode", ".idea" },
				},
			},
		},
	},
}

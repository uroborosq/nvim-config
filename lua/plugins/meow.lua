return {
	"retran/meow.yarn.nvim",
	dependencies = { "MunifTanjim/nui.nvim" },
	config = function()
		-- Using lua functions
		vim.keymap.set("n", "<leader>jb", function()
			require("meow.yarn").open_tree("type_hierarchy", "supertypes")
		end, { desc = "Typhierarchie (Obertypen)" })
		vim.keymap.set("n", "<leader>jB", function()
			require("meow.yarn").open_tree("type_hierarchy", "subtypes")
		end, { desc = "Typhierarchie (Untertypen)" })
		vim.keymap.set("n", "<leader>jd", function()
			require("meow.yarn").open_tree("call_hierarchy", "callers")
		end, { desc = "Aufrufhierarchie (Aufrufer)" })
		vim.keymap.set("n", "<leader>jD", function()
			require("meow.yarn").open_tree("call_hierarchy", "callees")
		end, { desc = "Aufrufhierarchie (Aufgerufene)" })
		vim.keymap.set("n", "<leader>ji", "<Plug>(MeowYarnLast)", { desc = "Letzte Hierarchie erneut öffnen" })

		-- Or using commands
		vim.keymap.set("n", "<leader>jR", "<Cmd>MeowYarn type super<CR>", { desc = "Obertypen" })
		vim.keymap.set("n", "<leader>jr", "<Cmd>MeowYarn type sub<CR>", { desc = "Untertypen" })
		vim.keymap.set("n", "<leader>jD", "<Cmd>MeowYarn call callers<CR>", { desc = "Aufrufer" })
		vim.keymap.set("n", "<leader>jd", "<Cmd>MeowYarn call callees<CR>", { desc = "Aufgerufene" })
		-- default
		require("meow.yarn").setup({
			window = {
				width = 0.8,
				height = 0.85,
				border = "rounded",
				preview_height_ratio = 0.35,
				-- "vertical": tree above, preview below (default); "horizontal": tree left, preview right
				layout = "vertical",
			},
			icons = {
				loading = "",
				placeholder = "",
				selected = "●",
				animation_frames = { "⠋", "⠙", "⠹", "⠸", "⠼", "⠴", "⠦", "⠧", "⠇", "⠏" },
			},
			mappings = {
				jump = "<CR>",
				toggle = "<Tab>",
				expand = "i",
				expand_alt = "<Right>",
				collapse = "m",
				collapse_alt = "<Left>",
				show_super_hierarchy = "E",
				show_sub_hierarchy = "N",
				quit = "q",
				breadcrumb_back = "<BS>",
				yank_path = "y",
				expand_all = "zO",
				collapse_all = "zC",
				filter = "/",
				preview_scroll_down = "<C-d>",
				preview_scroll_up = "<C-u>",
				sort = "s",
				toggle_select = "<Space>",
				clear_selection = "<Esc>",
				send_to_quickfix = "<C-q>",
			},
			quickfix = {
				-- Open trouble.nvim (when installed) instead of the built-in quickfix window.
				use_trouble = true,
			},
			-- Stay in the hierarchy window after jumping to a symbol.
			keep_open_on_jump = false,
			expand_depth = 3,
			preview_context_lines = 10,
			animation_speed = 100,
			hierarchies = {
				type_hierarchy = {
					icons = {
						class = "󰌗",
						struct = "󰙅",
						interface = "󰌆",
						default = "",
					},
				},
				call_hierarchy = {
					icons = {
						method = "󰆧",
						func = "󰊕",
						variable = "",
						default = "",
					},
				},
			},
			-- Optional: fully control how each node is rendered, see `:help meow-yarn-render-node`.
			-- render_node = function(node_info)
			--     return string.format("%s %s", node_info.icon, node_info.name)
			-- end,
		})
	end,
}

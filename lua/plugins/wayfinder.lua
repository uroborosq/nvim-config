return {
	"error311/wayfinder.nvim",
	keys = {
		{
			"<leader>tv",
			"<Plug>(WayfinderOpen)",
			desc = "Wayfinder öffnen",
			silent = true,
		},
	},
	opts = {},
	config = function(_, opts)
		require("wayfinder").setup(opts)

		-- Colemak-DH: Wayfinder belegt j/k/h/l/e fest (nicht konfigurierbar) und setzt die
		-- Belegungen nach jedem Rendern neu, deshalb werden sie danach jeweils umgelegt:
		-- n/e = runter/hoch, m/i = vorherige/nächste Facette, k = erkunden (vorher e).
		local actions = require("wayfinder.actions")
		local layout = require("wayfinder.layout")
		local function remap()
			for _, buf in ipairs(vim.api.nvim_list_bufs()) do
				if vim.api.nvim_buf_is_valid(buf) and vim.bo[buf].filetype == "wayfinder" then
					local function map(lhs, rhs)
						vim.keymap.set("n", lhs, rhs, { buffer = buf, nowait = true, silent = true })
					end
					map("n", actions.select_next)
					map("e", actions.select_prev)
					map("m", actions.prev_facet)
					map("i", actions.next_facet)
					map("k", actions.explore_selection)
					for _, lhs in ipairs({ "j", "h", "l" }) do
						pcall(vim.keymap.del, "n", lhs, { buffer = buf })
					end
				end
			end
		end
		local render = layout.render
		layout.render = function(...)
			local ok = render(...)
			vim.schedule(remap)
			return ok
		end
	end,
}

local prefix = "<leader>b"
return {
	{
		"nvim-neotest/neotest",
		dependencies = {
			"nvim-neotest/nvim-nio",
			"nvim-lua/plenary.nvim",
			"antoinemadec/FixCursorHold.nvim",
			"nvim-treesitter/nvim-treesitter",
		},
		keys = {
			{
				prefix .. "b",
				function()
					require("neotest").run.run()
				end,
				desc = "Nächstgelegenen Test ausführen",
			},
			{
				prefix .. "t",
				function()
					require("neotest").run.run(vim.fn.expand("%"))
				end,
				desc = "Alle Tests der Datei ausführen",
			},
			{
				prefix .. "s",
				function()
					require("neotest").run.run({ strategy = "dap" })
				end,
				desc = "Nächstgelegenen Test debuggen",
			},
			{
				prefix .. "m",
				function()
					require("neotest").output.open()
				end,
				desc = "Testausgabe anzeigen",
			},
			{
				prefix .. "y",
				function()
					require("neotest").output_panel.open()
				end,
				desc = "Ausgabefenster öffnen",
			},
			{
				"]b",
				function()
					require("neotest").jump.next()
				end,
				desc = "Nächster Test",
			},
			{
				"[b",
				function()
					require("neotest").jump.prev()
				end,
				desc = "Vorheriger Test",
			},
			{
				prefix .. "<CR>",
				function()
					require("neotest").summary.toggle()
				end,
				desc = "Testübersicht umschalten",
			},
		},
		opts = {
			discovery = {
				enabled = false,
			},
			output = {
				open_on_run = false,
			},
			summary = {
				-- Colemak-DH: m/n/e/i bewegen, verdrängte Befehle auf h/k/l
				mappings = {
					expand_all = "k",
					jumpto = "l",
					mark = "h",
					clear_marked = "H",
					next_failed = "N",
					prev_failed = "E",
				},
			},
		},
		config = function(_, opts)
			require("neotest").setup(opts)
		end,
	},
	{
		"andythigpen/nvim-coverage",
		keys = {
			{
				prefix .. "d" .. "b",
				function()
					require("coverage").toggle()
				end,
				desc = "Abdeckungszeichen umschalten",
			},
			{
				prefix .. "d" .. "r",
				function()
					require("coverage").summary()
				end,
				desc = "Abdeckungsübersicht anzeigen",
			},
			{
				prefix .. "d" .. "d",
				function()
					require("coverage").clear()
				end,
				desc = "Abdeckungszeichen entfernen",
			},
			{
				prefix .. "d" .. "i",
				function()
					require("coverage").load(true)
				end,
				desc = "Abdeckung laden und anzeigen",
			},
		},
		opts = {
			auto_reload = true,
		},
	},
}

local ignoring_code_actions = {
	["source.doc"] = true,
	["source.assembly"] = true,
	["source.test"] = true,
	["gopls.doc.features"] = true,
	["source.addTest"] = true,
	["source.toggleCompilerOptDetails"] = true,
	["source.splitPackage"] = true,
}

--- @argument action lsp.CodeAction|lsp.Command
--- @return boolean
local function is_gopls(action)
	if not (action.command == nil) then
		if not (action.command.command == nil) then
			if not (action.command.command:find("gopls") == nil) then
				return true
			end
		end
	end

	if not (action.data == nil) then
		if not (action.data.command == nil) then
			if not (action.data.command:find("gopls") == nil) then
				return true
			end
		end
	end
	return false
end

return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	opts = {
		spec = {
			-- Gruppen
			{
				mode = { "n", "x" },
				{ "<leader>a", group = "KI / Claude Code" },
				{ "<leader>z", group = "Puffer" },
				{ "<leader>t", group = "Suchen" },
				{ "<leader>g", group = "Git" },
				{ "<leader>G", group = "Golang" },
				{ "<leader>m", group = "Harpoon" },
				{ "<leader>i", group = "LSP" },
				{ "<leader>h", group = "Markdown" },
				{ "<leader>k", group = "Mehrfachcursor / Benachrichtigungen" },
				{ "<leader>;", group = "Plugins" },
				{ "<leader>p", group = "Pull-Requests" },
				{ "<leader>r", group = "Suchen und Ersetzen" },
				{ "<leader>R", group = "Sitzungen" },
				{ "<leader>b", group = "Tests" },
				{ "<leader>bd", group = "Testabdeckung" },
				{ "<leader>l", group = "Oberfläche umschalten" },
				{ "<leader>j", group = "Hierarchien (Yarn)" },
				{ "<localleader>b", group = "Aufgaben" },
				{ "[", group = "Vorherige" },
				{ "]", group = "Nächste" },
				{ "g", group = "Gehe zu" },
				{ "z", group = "Faltung und Ansicht" },
				{ "<c-w>", group = "Fenster" },
			},
			{
				mode = { "o", "x" },
				{ "a", group = "Um (außen)" },
				{ "l", group = "Innerhalb" }, -- Colemak-DH: l statt i
			},
			-- Belegungen, die Plugins selbst anlegen: hier nur die Beschriftung
			{ "<leader>/", desc = "Kommentar umschalten", mode = { "n", "x" } },
			{ "<leader>ip", desc = "Umbenennen (Go-Methode über Interfaces, sonst LSP)" },
			{ "<leader>pD", desc = "Pull-Request erstellen" },
			{ "<leader>ph", desc = "Pull-Request mergen" },
			{ "<leader>pq", desc = "Pull-Request schließen" },
			{ "<leader>pR", desc = "Pull-Request-Statistik" },
			{ "<leader>bp", desc = "Letzte Aufgabe erneut ausführen" },
			{
				mode = { "n" },
				{
					"<leader>iT",
					function()
						vim.cmd("write")
						local file = vim.fn.expand("%:p")
						local cmd = { "golangci-lint", "run", "--fix", file }

						vim.fn.jobstart(cmd, {
							stderr_buffered = true,
							on_stderr = function(_, data)
								if data and #data > 1 then
									vim.notify(table.concat(data, "\n"), vim.log.levels.WARN)
								end
							end,
							on_exit = function()
								vim.notify("golangci-lint --fix done")
								vim.cmd("<cmd>e<br>")
							end,
						})
					end,
					desc = "golangci-lint --fix für aktuelle Datei",
				},

				{ "<leader>Gd", "<cmd>GoCmt<CR>", desc = "Kommentar generieren", silent = true },
				{ "<leader>Gf", "<cmd>GoIfErr<CR>", desc = "if err generieren", silent = true },
				{ "<leader>Gs", "<cmd>GoMod tidy<CR>", desc = "go mod tidy ausführen", silent = true },
				{ "<leader>Gg", "<cmd>GoGenerate %<CR>", desc = "go generate für aktuelle Datei", silent = true },
				{ "<leader>GG", "<cmd>GoGenerate<CR>", desc = "go generate für alles", silent = true },

				-- без <CR>, чтобы вводить аргументы
				{ "<leader>Gu", "<cmd>GoImpl ", desc = "Interface implementieren" },
				{ "<leader>GU", "<cmd>GoMod init ", desc = "go mod init ausführen" },

				{ "<leader>Ga", "<cmd>GoTagAdd json<CR>", desc = "JSON-Tags zum Struct hinzufügen", silent = true },

				{ "<leader>Gb", "<cmd>GoTestAdd<CR>", desc = "Tests für aktuelle Methode generieren", silent = true },
				{ "<leader>GB", "<cmd>GoTestsExp<CR>", desc = "Tests für exportierte Methoden generieren", silent = true },
			},
			{
				mode = { "i" },
				{ "<C-E>", "<esc><cmd>GoIfErr<CR>i", desc = "if err generieren", silent = true },
			},
			{
				{
					"<leader>id",
					function()
						require("telescope.builtin").lsp_incoming_calls()
					end,
					desc = "Eingehende Aufrufe",
					mode = "n",
				},
				{
					"<leader>iD",
					function()
						require("telescope.builtin").lsp_outgoing_calls()
					end,
					desc = "Ausgehende Aufrufe",
					mode = "n",
				},
				{
					"<leader>iA",
					function()
						vim.lsp.buf.code_action()
					end,
					desc = "Alle Code-Aktionen anzeigen",
					mode = "n",
				},
				{
					"<leader>il",
					"<cmd>lsp restart<CR>",
					desc = "LSP neu starten",
					silent = true,
					mode = "n",
				},
				{
					"<leader>ia",
					function()
						vim.lsp.buf.code_action({
							filter = function(action)
								local gopls_detected = is_gopls(action)
								if gopls_detected and ignoring_code_actions[action.kind] then
									return false
								end
								return true
							end,
						})
					end,
					desc = "Code-Aktionen anzeigen",
					mode = "n",
				},
			},
		},
	},
	keys = {
		{
			"<leader>?",
			function()
				require("which-key").show({ global = false })
			end,
			desc = "Puffer-lokale Tastenbelegungen",
		},
	},
}

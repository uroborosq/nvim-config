-- Baut das Projekt mit cargo und liefert die erzeugten ausführbaren Dateien.
local function cargo_executables()
	local result = vim.system({ "cargo", "build", "--message-format=json" }, { text = true }):wait()
	if result.code ~= 0 then
		vim.notify("cargo build ist fehlgeschlagen:\n" .. (result.stderr or ""), vim.log.levels.ERROR)
		return {}
	end

	local executables = {}
	for line in vim.gsplit(result.stdout or "", "\n", { plain = true, trimempty = true }) do
		local ok, msg = pcall(vim.json.decode, line)
		if ok and type(msg) == "table" and msg.reason == "compiler-artifact" and type(msg.executable) == "string" then
			table.insert(executables, msg.executable)
		end
	end

	return executables
end

return {
	{
		"neovim/nvim-lspconfig",
		optional = true,
		opts = function(_, _)
			vim.lsp.config("rust_analyzer", {
				settings = {
					["rust-analyzer"] = {
						cargo = {
							allFeatures = true,
							buildScripts = { enable = true },
						},
						check = {
							command = "clippy",
						},
						procMacro = { enable = true },
						completion = {
							postfix = { enable = true },
						},
						inlayHints = {
							closureReturnTypeHints = { enable = "with_block" },
							lifetimeElisionHints = { enable = "skip_trivial" },
						},
					},
				},
			})
		end,
	},
	{
		"nvim-treesitter/nvim-treesitter",
		opts = {
			ensure_installed = {
				rust = "rust",
				toml = "toml",
			},
		},
	},
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		opts = function(_, opts)
			opts.ensure_installed = opts.ensure_installed or {}
			opts.ensure_installed = vim.list_extend(opts.ensure_installed, { "rust-analyzer" })
		end,
	},
	{
		"jay-babu/mason-nvim-dap.nvim",
		opts = function(_, opts)
			opts.ensure_installed = opts.ensure_installed or {}
			opts.ensure_installed = vim.list_extend(opts.ensure_installed, { "codelldb" })
		end,
	},
	{
		"stevearc/conform.nvim",
		optional = true,
		opts = {
			formatters_by_ft = {
				rust = { "rustfmt" },
			},
		},
	},
	{
		"mfussenegger/nvim-dap",
		optional = true,
		config = function()
			local dap = require("dap")

			dap.adapters.codelldb = {
				type = "server",
				port = "${port}",
				executable = {
					command = "codelldb",
					args = { "--port", "${port}" },
				},
			}

			dap.configurations.rust = {
				{
					name = "Cargo: bauen und debuggen",
					type = "codelldb",
					request = "launch",
					cwd = "${workspaceFolder}",
					stopOnEntry = false,
					program = function()
						local executables = cargo_executables()
						if #executables == 0 then
							return dap.ABORT
						end
						if #executables == 1 then
							return executables[1]
						end

						return coroutine.create(function(co)
							vim.ui.select(executables, { prompt = "Ausführbare Datei wählen" }, function(choice)
								coroutine.resume(co, choice or dap.ABORT)
							end)
						end)
					end,
				},
			}
		end,
	},
	{
		"rouge8/neotest-rust",
		dependencies = {
			"nvim-neotest/nvim-nio",
			"nvim-lua/plenary.nvim",
			"nvim-treesitter/nvim-treesitter",
			{
				"nvim-neotest/neotest",
				opts = function(_, opts)
					opts.adapters = opts.adapters or {}
					opts.adapters = vim.list_extend(opts.adapters, {
						require("neotest-rust")({
							args = { "--no-capture" },
							dap_adapter = "codelldb",
						}),
					})

					return opts
				end,
			},
		},
	},
	{
		"saecki/crates.nvim",
		event = { "BufRead Cargo.toml" },
		opts = {
			lsp = {
				enabled = true,
				actions = true,
				completion = true,
				hover = true,
			},
		},
	},
}

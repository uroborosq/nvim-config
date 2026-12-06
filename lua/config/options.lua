local map = vim.keymap.set
local opts = { noremap = true, silent = true }

vim.opt.shortmess:append("I")

vim.g.mapleader = " "
vim.g.maplocalleader = ","
vim.opt.clipboard = "unnamedplus"
vim.opt.hlsearch = false

-- undotree
vim.cmd("packadd nvim.undotree")
vim.keymap.set({ "n" }, "<leader>U", "<cmd>Undotree<cr>", { noremap = true, silent = true, desc = "Undo-Verlauf umschalten" })

local undo_dir = vim.fn.stdpath("data") .. "/undo"

if vim.fn.isdirectory(undo_dir) == 0 then
	vim.fn.mkdir(undo_dir, "p")
end

vim.opt.undodir = undo_dir
vim.opt.undofile = true

vim.diagnostic.config({
	virtual_text = true,
	virtual_lines = false,
	float = {
		enabled = true,
	},
	jump = {
		float = false,
	},
	underline = true,
}) -- Disable Neovim's default virtual text diagnostics

-- system clipboard
vim.keymap.set({ "n", "v" }, "<c-c>", '"+y', { remap = true, desc = "In Systemzwischenablage kopieren" })
vim.keymap.set("n", "<c-v>", '"+p', { remap = true, desc = "Aus Systemzwischenablage einfügen" })
vim.keymap.set({ "i", "c" }, "<c-v>", "<c-r>+", { desc = "Aus Systemzwischenablage einfügen" })
-- use <c-r> to insert original character without triggering things like auto-pairs
vim.keymap.set("i", "<c-r>", "<c-v>", { desc = "Zeichen wörtlich einfügen" })

vim.keymap.set({ "n", "v" }, "d", '"_d', { noremap = true, desc = "Löschen ohne Register" })
vim.keymap.set({ "n", "v" }, "<Del>", '"_<Del>', { noremap = true, desc = "Zeichen löschen ohne Register" })
vim.keymap.set("n", "dd", '"_dd', { noremap = true, desc = "Zeile löschen ohne Register" })
vim.keymap.set("n", "D", '"_D', { noremap = true, desc = "Bis Zeilenende löschen ohne Register" })
vim.keymap.set({ "n", "v" }, "c", '"_c', { noremap = true, desc = "Ändern ohne Register" })
vim.keymap.set({ "n", "v" }, "p", "P", { noremap = true, desc = "Einfügen ohne Register zu überschreiben" })
vim.keymap.set({ "n" }, "<esc>", "<cmd>noh<cr>", { silent = true, desc = "Suchhervorhebung aufheben" })

map("n", "<leader>w", "<cmd>w<cr>", vim.tbl_extend("force", opts, { desc = "Datei speichern" }))
map("n", "<leader>q", "<cmd>q<cr>", vim.tbl_extend("force", opts, { desc = "Fenster schließen" }))

map("n", "<leader>R", "<cmd>restart<cr>", vim.tbl_extend("force", opts, { desc = "Neustarten" }))

-- пример: удобное закрытие буфера
map("n", "<leader>c", "<cmd>bdelete<cr>", vim.tbl_extend("force", opts, { desc = "Puffer schließen" }))
map("n", "<leader>Q", "<cmd>qa<cr>", vim.tbl_extend("force", opts, { desc = "Alles beenden" }))
map("n", "|", "<cmd>vsplit<cr>", vim.tbl_extend("force", opts, { desc = "Vertikal teilen" }))
map("n", "\\", "<cmd>split<cr>", vim.tbl_extend("force", opts, { desc = "Horizontal teilen" }))

-- Colemak-DH: Bewegung liegt auf m/n/e/i (physisch dort, wo bei QWERTY h/j/k/l liegen).
-- Die Paare werden vollständig getauscht: h=Marke, j=nächster Treffer, k=Wortende, l=Einfügen
-- (in x/o ist l das "inner"-Präfix, z. B. dlw). Großbuchstaben analog.
local colemak_swap = {
	{ "m", "h", "Links" },
	{ "n", "j", "Runter" },
	{ "e", "k", "Hoch" },
	{ "i", "l", "Rechts" },
	{ "h", "m", "Marke setzen" },
	{ "j", "n", "Nächster Suchtreffer" },
	{ "k", "e", "Wortende" },
	{ "l", "i", "Einfügen / inneres Textobjekt" },
	{ "M", "H", "Zum oberen Bildschirmrand" },
	{ "N", "J", "Zeilen verbinden" },
	{ "I", "L", "Zum unteren Bildschirmrand" },
	{ "H", "M", "Zur Bildschirmmitte" },
	{ "J", "N", "Vorheriger Suchtreffer" },
	{ "K", "E", "WORT-Ende" },
	{ "L", "I", "Am Zeilenanfang einfügen" },
	{ "gn", "gj", "Bildschirmzeile runter" },
	{ "ge", "gk", "Bildschirmzeile hoch" },
	{ "gj", "gn", "Nächsten Suchtreffer auswählen" },
	{ "gk", "ge", "Zum vorherigen Wortende" },
}
for _, m in ipairs(colemak_swap) do
	vim.keymap.set({ "n", "x", "o" }, m[1], m[2], { noremap = true, desc = m[3] })
end
-- E übernimmt K: LSP-Hover, sonst keywordprg. Das globale K-Mapping oben verhindert,
-- dass Neovim sein puffer-lokales Standard-K (Hover) setzt.
vim.keymap.set({ "x", "o" }, "E", "K", { noremap = true, desc = "Schlüsselwort nachschlagen" })
vim.keymap.set("n", "E", function()
	if #vim.lsp.get_clients({ bufnr = 0, method = "textDocument/hover" }) > 0 then
		vim.lsp.buf.hover()
	else
		vim.cmd.normal({ "K", bang = true })
	end
end, { desc = "Hover / Schlüsselwort nachschlagen" })

-- <C-w>-Befehle: Richtungen auf m/n/e/i, die verdrängten Befehle auf h/j/k/l
for _, pair in ipairs({ { "m", "h" }, { "n", "j" }, { "e", "k" }, { "i", "l" } }) do
	for _, p in ipairs({ pair, { pair[1]:upper(), pair[2]:upper() } }) do
		vim.keymap.set("n", "<C-w>" .. p[1], "<C-w>" .. p[2], { noremap = true, desc = "Fenster: <C-w>" .. p[2] })
		vim.keymap.set("n", "<C-w>" .. p[2], "<C-w>" .. p[1], { noremap = true, desc = "Fenster: <C-w>" .. p[1] })
	end
end

vim.keymap.set("n", "<C-m>", "<C-w>h", { desc = "Zum linken Fenster" })
vim.keymap.set("n", "<C-i>", "<C-w>l", { desc = "Zum rechten Fenster" })
vim.keymap.set("n", "<C-n>", "<C-w>j", { desc = "Zum unteren Fenster" })
vim.keymap.set("n", "<C-e>", "<C-w>k", { desc = "Zum oberen Fenster" })
-- Neovim trennt <C-m>/<CR> und <C-i>/<Tab> nur, wenn beide Tasten gemappt sind:
-- ohne diese beiden Zeilen würden Enter und Tab das Fenster wechseln.
vim.keymap.set("n", "<CR>", "<CR>", { noremap = true, desc = "Enter" })
vim.keymap.set("n", "<Tab>", "<Tab>", { noremap = true, desc = "Sprungliste vorwärts" })

-- langmap greift nicht bei Strg-Kombinationen: im russischen Layout kommt <C-р> statt <C-m> an.
-- Die lateinische Taste wird neu eingespeist, damit alle ihre Mappings greifen
-- (Fensterwechsel, Terminal, Telescope, blink). nvim_input statt remap, weil eine rechte
-- Seite "<C-m>"/"<C-i>" zu <CR>/<Tab> vereinfacht würde.
for ru, en in pairs({ ["р"] = "m", ["о"] = "n", ["л"] = "e", ["д"] = "i" }) do
	vim.keymap.set({ "n", "x", "s", "o", "i", "c", "t" }, "<C-" .. ru .. ">", function()
		vim.api.nvim_input("<C-" .. en .. ">")
	end, { desc = "Strg+" .. en .. " (russisches Layout)" })
end

vim.keymap.set("n", "<C-S-Up>", "<cmd>resize +2<cr>", { desc = "Fensterhöhe vergrößern", silent = true })
vim.keymap.set("n", "<C-S-Down>", "<cmd>resize -2<cr>", { desc = "Fensterhöhe verkleinern", silent = true })
vim.keymap.set("n", "<C-S-Left>", "<cmd>vertical resize -2<cr>", { desc = "Fensterbreite verkleinern", silent = true })
vim.keymap.set("n", "<C-S-Right>", "<cmd>vertical resize +2<cr>", { desc = "Fensterbreite vergrößern", silent = true })

vim.keymap.set({ "n", "t" }, "]T", "<cmd>tabnext<cr>", { desc = "Nächster Tab", silent = true })
vim.keymap.set({ "n", "t" }, "[T", "<cmd>tabprev<cr>", { desc = "Vorheriger Tab", silent = true })

vim.opt.tabstop = 4
-- vim.opt.termguicolors = true
vim.opt.relativenumber = true -- sets vim.opt.relativenumber
vim.opt.number = true -- sets vim.opt.numbe
vim.opt.spell = true
vim.opt.spelllang = { "en_us", "ru" }
vim.opt.spelloptions = "camel"
-- vim.opt.signcolumn = "auto" -- sets vim.opt.signcolumn to auto
vim.opt.wrap = false
vim.keymap.set("n", "<leader>uw", function()
	vim.opt_local.wrap = not vim.wo.wrap
	vim.notify("wrap: " .. tostring(vim.wo.wrap))
end, { silent = true, desc = "Zeilenumbruch umschalten" })
vim.keymap.set("n", "<leader>ud", function()
	local enabled = vim.diagnostic.is_enabled()
	vim.diagnostic.enable(not enabled)
	local ok, tiny = pcall(require, "tiny-inline-diagnostic")
	if ok then
		if enabled then
			tiny.disable()
		else
			tiny.enable()
		end
	end
	vim.notify("diagnostics: " .. tostring(not enabled))
end, { silent = true, desc = "Diagnosen umschalten" })
vim.keymap.set("n", "<leader>us", function()
	vim.opt_local.spell = not vim.wo.spell
	vim.notify("spell: " .. tostring(vim.wo.spell))
end, { silent = true, desc = "Rechtschreibprüfung umschalten" })
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
-- vim.opt.laststatus = 3
vim.opt.autoread = true
vim.opt.expandtab = true
-- ЙЦУКЕН → Colemak-DH (ANSI): jede russische Taste verhält sich wie dieselbe physische Taste.
-- Mappings greifen bei per langmap übersetzten Mehrbyte-Zeichen nicht (р → m würde das
-- eingebaute m auslösen, nicht das Mapping m → h). Deshalb steht der m/n/e/i-Tausch von oben
-- hier schon im Ziel: р liefert direkt h, ь (physisch h) liefert m usw.
local langmap_swap = {}
for a, b in pairs({ m = "h", n = "j", e = "k", i = "l" }) do
	langmap_swap[a], langmap_swap[b] = b, a
	langmap_swap[a:upper()], langmap_swap[b:upper()] = b:upper(), a:upper()
end
local langmap = {}
local function add_langmap(ru, en)
	local i = 0
	for ch in ru:gmatch("[%z\1-\127\194-\244][\128-\191]*") do
		i = i + 1
		local target = en:sub(i, i)
		target = langmap_swap[target] or target
		-- , ; " | und \ müssen in langmap mit Backslash maskiert werden
		langmap[#langmap + 1] = ch .. target:gsub('[,;"|\\]', "\\%0")
	end
end
add_langmap("йцукенгшщзхъ", "qwfpbjluy;[]")
add_langmap("фывапролджэ", "arstgmneio'")
add_langmap("ячсмитьбю", "xcdvzkh,.")
add_langmap("ЙЦУКЕНГШЩЗХЪ", "QWFPBJLUY:{}")
add_langmap("ФЫВАПРОЛДЖЭ", 'ARSTGMNEIO"')
add_langmap("ЯЧСМИТЬБЮ", "XCDVZKH<>")
vim.opt.langmap = langmap
vim.o.autoread = true
vim.g.autoread = true

vim.opt.splitright = true
vim.opt.splitbelow = true

-- damit scope.nvim die Buffer-pro-Tab-Verteilung in Sessions speichert
vim.opt.sessionoptions:append("globals")
-- Terminals nicht in Sessions speichern: beim Wiederherstellen startet sonst ein neuer, leerer Prozess
vim.opt.sessionoptions:remove("terminal")

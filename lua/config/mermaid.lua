-- AI-generated: this entire module was written by Claude (Anthropic).
--
-- Workarounds for tree-sitter-mermaid, which cannot parse many valid constructs
-- (edge labels with commas, quotes or parens: `A -->|"Foo()"| B`).
--
-- 1. `#mermaid-clean-row?` predicate: queries/mermaid/highlights.scm guards every
--    pattern with it, so error recovery no longer paints keyword fragments inside
--    words ("par" in "partner").
-- 2. Fallback highlighter: rows of a flowchart that contain a parse error get
--    simple pattern-based highlighting (node ids, brackets, arrows, `&`, `|`)
--    through a decoration provider. Works for .mmd files and for ```mermaid
--    blocks injected into markdown.
local M = {}

--- ERROR nodes often start right after the previous valid token (end of the
--- previous line), so take the start row of their first leaf instead.
local function content_start_row(node)
	local first = node:child(0)
	if first then
		return content_start_row(first)
	end
	return (node:range())
end

local function row_has_error(node, row)
	for child in node:iter_children() do
		local _, _, er = child:range()
		local sr = content_start_row(child)
		if sr <= row and row <= er and child:has_error() then
			if child:type() == "ERROR" or child:missing() or row_has_error(child, row) then
				return true
			end
		end
	end
	return false
end

local function register_predicate()
	vim.treesitter.query.add_predicate("mermaid-clean-row?", function(match, _, _, pred)
		local nodes = match[pred[2]]
		if not nodes then
			return true
		end
		for _, node in ipairs(nodes) do
			local root = node:tree():root()
			if root:has_error() then
				local sr, _, er = node:range()
				for row = sr, er do
					if row_has_error(root, row) then
						return false
					end
				end
			end
		end
		return true
	end, { force = true })
end

-- Fallback tokenizer ---------------------------------------------------------

local KEYWORDS = {
	flowchart = true,
	graph = true,
	subgraph = true,
	["end"] = true,
	direction = true,
	class = true,
	classDef = true,
	style = true,
	linkStyle = true,
	click = true,
}
local CLOSE = { ["["] = "]", ["("] = ")", ["{"] = "}" }

--- Index of the bracket closing the one at `i`, skipping quoted text.
local function find_close(line, i, open, close)
	local depth, in_quote = 0, false
	for j = i, #line do
		local ch = line:sub(j, j)
		if ch == '"' then
			in_quote = not in_quote
		elseif not in_quote then
			if ch == open then
				depth = depth + 1
			elseif ch == close then
				depth = depth - 1
				if depth == 0 then
					return j
				end
			end
		end
	end
end

--- Returns a list of { start_col, end_col, capture } (0-based, end-exclusive).
function M.tokenize(line)
	local out = {}
	local function add(s, e, capture)
		out[#out + 1] = { s - 1, e, capture }
	end

	local i, n = 1, #line
	local kw_start, word, kw_end = line:match("^%s*()(%a+)()")
	if word and KEYWORDS[word] then
		add(kw_start, kw_end - 1, "keyword")
		i = kw_end
	end

	while i <= n do
		local c = line:sub(i, i)
		local arrow = line:match("^<?[%-=%.][%-=%.]+[>xo]?", i)
		if arrow and line:sub(i + #arrow, i + #arrow):match("[%w_]") and arrow:match("[xo]$") then
			arrow = arrow:sub(1, -2) -- `--o` followed by a word: `o` belongs to the id
		end

		if line:sub(i, i + 1) == "%%" then
			add(i, n, "comment")
			break
		elseif c == '"' then
			i = (line:find('"', i + 1, true) or n) + 1
		elseif c == "|" then
			local j = line:find("|", i + 1, true)
			add(i, i, "punctuation.bracket")
			if not j then
				break
			end
			add(j, j, "punctuation.bracket")
			i = j + 1
		elseif CLOSE[c] then
			local j = find_close(line, i, c, CLOSE[c])
			-- multi-char shape delimiters: [[ ]], [( )], (( )), {{ }}, [/ /] ...
			local open_end = i
			while j and open_end + 1 < j and line:sub(open_end + 1, open_end + 1):match("[%[%(%{/\\]") do
				open_end = open_end + 1
			end
			add(i, open_end, "punctuation.bracket")
			if not j then
				break
			end
			local close_start = j
			while close_start - 1 > open_end and line:sub(close_start - 1, close_start - 1):match("[%]%)%}/\\]") do
				close_start = close_start - 1
			end
			add(close_start, j, "punctuation.bracket")
			i = j + 1
		elseif c == "&" then
			add(i, i, "operator")
			i = i + 1
		elseif arrow and arrow:match("[%-=]") then
			add(i, i + #arrow - 1, "operator")
			i = i + #arrow
		elseif c:match("[%w_]") then
			local e = line:match("^[%w_]+()", i)
			add(i, e - 1, "variable.member")
			i = e
		else
			i = i + 1
		end
	end
	return out
end

-- Decoration provider --------------------------------------------------------

local ns = vim.api.nvim_create_namespace("mermaid_fallback_hl")
local error_rows = {} ---@type table<integer, table<integer, true>> win -> set of rows

local function collect_error_rows(buf, toprow, botrow)
	local hl = vim.treesitter.highlighter.active[buf]
	if not hl then
		return nil
	end
	local rows
	hl.tree:for_each_tree(function(tstree, ltree)
		if ltree:lang() ~= "mermaid" then
			return
		end
		local root = tstree:root()
		local diagram = root:named_child(0)
		if not root:has_error() or not diagram or diagram:type() ~= "diagram_flow" then
			return
		end
		local sr, _, er = root:range()
		for row = math.max(sr, toprow), math.min(er, botrow) do
			if row_has_error(root, row) then
				rows = rows or {}
				rows[row] = true
			end
		end
	end)
	return rows
end

local function register_fallback()
	vim.api.nvim_set_decoration_provider(ns, {
		on_win = function(_, win, buf, toprow, botrow)
			error_rows[win] = collect_error_rows(buf, toprow, botrow)
			return error_rows[win] ~= nil
		end,
		on_line = function(_, win, buf, row)
			local rows = error_rows[win]
			if not (rows and rows[row]) then
				return
			end
			local line = vim.api.nvim_buf_get_lines(buf, row, row + 1, false)[1] or ""
			for _, tok in ipairs(M.tokenize(line)) do
				vim.api.nvim_buf_set_extmark(buf, ns, row, tok[1], {
					end_col = tok[2],
					hl_group = "@" .. tok[3] .. ".mermaid",
					priority = vim.hl.priorities.treesitter + 1,
					ephemeral = true,
				})
			end
		end,
	})
end

function M.setup()
	register_predicate()
	register_fallback()
end

return M

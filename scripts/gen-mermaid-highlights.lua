-- AI-generated: this entire script was written by Claude (Anthropic).
--
-- Usage (from the config root): nvim --headless -l scripts/gen-mermaid-highlights.lua
_G.SRC = _G.SRC or vim.fn.expand("~/.local/share/nvim/lazy/nvim-treesitter/runtime/queries/mermaid/highlights.scm")
_G.DST = _G.DST or vim.fn.expand("~/.config/nvim/queries/mermaid/highlights.scm")
local src = table.concat(vim.fn.readfile(_G.SRC), "\n")
local out, i, n = {}, 1, #src
local header = {
  "; Override of nvim-treesitter's mermaid highlights, generated from upstream.",
  "; Every pattern is guarded with (#mermaid-clean-row? ...), defined in",
  "; lua/config/mermaid.lua (error rows get a pattern-based fallback there),",
  "; so tree-sitter never highlights rows that contain a parse error,",
  "; because tree-sitter-mermaid fails on edge labels like -->|\"Foo()\"| and then",
  "; paints keyword fragments inside words.",
  "; Regenerate: nvim --headless -l scripts/gen-mermaid-highlights.lua",
  "",
}
while i <= n do
  local c = src:sub(i, i)
  if c:match("%s") then i = i + 1
  elseif c == ";" then local e = src:find("\n", i) or n + 1; table.insert(out, src:sub(i, e - 1)); i = e + 1
  else
    -- read one top-level pattern: balanced brackets, then trailing captures
    local start, depth = i, 0
    repeat
      local ch = src:sub(i, i)
      if ch == '"' then
        i = i + 1
        while src:sub(i, i) ~= '"' do if src:sub(i, i) == "\\" then i = i + 1 end; i = i + 1 end
      elseif ch == ";" then i = (src:find("\n", i) or n) - 1
      elseif ch == "(" or ch == "[" then depth = depth + 1
      elseif ch == ")" or ch == "]" then depth = depth - 1 end
      i = i + 1
    until depth == 0
    local caps = {}
    while true do
      local s, e, cap = src:find("^%s*(@[%w%._]+)", i)
      if not s then break end
      table.insert(caps, cap); i = e + 1
    end
    local pat = src:sub(start, i - 1)
    if #caps == 0 then
      for cap in pat:gmatch("@[%w%._]+") do table.insert(caps, cap) end
    end
    table.insert(out, "(" .. pat .. "\n  (#mermaid-clean-row? " .. caps[1] .. "))\n")
  end
end
vim.fn.mkdir(vim.fn.fnamemodify(_G.DST, ":h"), "p")
vim.fn.writefile(vim.split(table.concat(header, "\n") .. table.concat(out, "\n"), "\n"), _G.DST)

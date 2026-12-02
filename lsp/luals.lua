return {
  cmd = { "lua-language-server" },
  filetypes = { "lua" },
  root_markers = {
    ".luarc.json",
    ".luarc.jsonc",
  },
  -- https://luals.github.io/wiki/settings/
  settings = {
    Lua = {
      completion = {
        callSnippet = "Replace",
      },
    },
  },
}

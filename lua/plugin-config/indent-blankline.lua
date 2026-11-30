local exclude_filetypes = {
  "null-ls-info",
  "dashboard",
  "packer",
  "terminal",
  "help",
  "log",
  "markdown",
  "TelescopePrompt",
  "lsp-installer",
  "lspinfo",
  "toggleterm",
  "text",
}

-- indent-blankline v3
local ok_ibl, ibl = pcall(require, "ibl")
if ok_ibl then
  ibl.setup({
    indent = { char = "▏" },
    scope = { enabled = true, show_start = true },
    exclude = { filetypes = exclude_filetypes },
  })
  return
end

-- indent-blankline v2
local ok_old, indent_blankline = pcall(require, "indent_blankline")
if not ok_old then
  vim.notify("没有找到 indent_blankline")
  return
end

indent_blankline.setup({
  space_char_blankline = " ",
  show_current_context = true,
  show_current_context_start = true,
  context_patterns = {
    "class",
    "function",
    "method",
    "element",
    "^if",
    "^while",
    "^for",
    "^object",
    "^table",
    "block",
    "arguments",
  },
  filetype_exclude = exclude_filetypes,
  char = "▏",
})

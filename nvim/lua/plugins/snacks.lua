require("snacks").setup({
  bigfile = { enabled = true },
  dashboard = { enabled = false },
  -- Yazi owns directory buffers via open_for_directories. Keep the Snacks
  -- explorer available without letting both plugins replace netrw.
  explorer = { enabled = true, replace_netrw = false },
  indent = { enabled = false },
  input = { enabled = true },
  picker = { enabled = true },
  notifier = { enabled = true },
  quickfile = { enabled = true },
  scope = { enabled = true },
  scroll = { enabled = true },
  statuscolumn = { enabled = true },
  words = { enabled = true },
})

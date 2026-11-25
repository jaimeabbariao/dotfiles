vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
require("config.options")
require("config.autocmds")
require("config.keymaps")

assert(vim.pack, "This configuration requires Neovim 0.12 or newer")
require("plugins.editing")

if vim.g.vscode then
  require("plugins.vscode")
  return
end

vim.g.loaded_netrwPlugin = 1
require("config.pack")

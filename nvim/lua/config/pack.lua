local github = "https://github.com/"
vim.pack.add({
  github .. "craftzdog/solarized-osaka.nvim",
  { src = github .. "embark-theme/vim", name = "embark" },
  github .. "folke/snacks.nvim",
  github .. "folke/zen-mode.nvim",
  github .. "nvim-lua/plenary.nvim",
  { src = github .. "mikavilpas/yazi.nvim", version = vim.version.range("*") },
  { src = github .. "saghen/blink.cmp", version = vim.version.range("1.*") },
  github .. "stevearc/conform.nvim",
  github .. "neovim/nvim-lspconfig",
  github .. "mason-org/mason.nvim",
  github .. "WhoIsSethDaniel/mason-tool-installer.nvim",
  github .. "mason-org/mason-lspconfig.nvim",
  github .. "b0o/SchemaStore.nvim",
  github .. "mrcjkb/rustaceanvim",
  github .. "nvim-mini/mini.hipatterns",
  github .. "smjonas/inc-rename.nvim",
  { src = github .. "ThePrimeagen/harpoon", version = "harpoon2" },
  github .. "nvim-neotest/nvim-nio",
  github .. "nvim-treesitter/nvim-treesitter",
  github .. "nvim-neotest/neotest",
  github .. "olimorris/neotest-rspec",
}, { confirm = false })

require("config.theme").setup()
require("plugins.snacks")
require("plugins.blink")
require("plugins.formatting")
require("mason").setup()
require("mason-tool-installer").setup({
  ensure_installed = { "stylua", "shfmt", "shellcheck", "erb-formatter", "erb-lint" },
})
vim.lsp.config(
  "jsonls",
  { settings = { json = { schemas = require("schemastore").json.schemas(), validate = { enable = true } } } }
)
local servers = { "bashls", "copilot", "eslint", "jsonls", "lua_ls", "rubocop", "ruby_lsp", "sorbet" }
require("mason-lspconfig").setup({ ensure_installed = servers, automatic_enable = false })
vim.lsp.enable(servers)
vim.lsp.enable("tsc")
require("nvim-treesitter").install({ "bash", "json", "lua", "ruby", "rust", "javascript", "typescript", "tsx" })
vim.api.nvim_create_autocmd("FileType", {
  callback = function(event)
    local language = vim.treesitter.language.get_lang(event.match)
    if language and vim.treesitter.language.add(language) then
      vim.treesitter.start(event.buf, language)
    end
  end,
})
vim.lsp.inline_completion.enable()
require("yazi").setup({ open_for_directories = true, keymaps = { show_help = "<f1>" } })
local hipatterns = require("mini.hipatterns")
hipatterns.setup({ highlighters = { hex_color = hipatterns.gen_highlighter.hex_color() } })
require("inc_rename").setup()
require("harpoon"):setup({ settings = { save_on_toggle = true } })
require("neotest").setup({ adapters = { require("neotest-rspec") } })
require("plugins.keymaps")

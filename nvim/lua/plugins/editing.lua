vim.pack.add({
  "https://github.com/nvim-mini/mini.comment",
  "https://github.com/nvim-mini/mini.surround",
  "https://github.com/gbprod/yanky.nvim",
  "https://github.com/monaqa/dial.nvim",
}, { confirm = false })

require("mini.comment").setup()
require("mini.surround").setup({
  mappings = {
    add = "gsa",
    delete = "gsd",
    find = "gsf",
    find_left = "gsF",
    highlight = "gsh",
    replace = "gsr",
    update_n_lines = "gsn",
  },
})
require("yanky").setup()
local augend = require("dial.augend")
local dials = require("dial.config").augends
local defaults = vim.list_extend(vim.deepcopy(dials:get("default")), {
  augend.constant.alias.bool,
  augend.constant.alias.Bool,
  augend.constant.alias.en_weekday,
})
dials:register_group({ default = defaults })
local js = { augend.constant.new({ elements = { "let", "const" } }) }
local css = { augend.hexcolor.new({ case = "lower" }), augend.hexcolor.new({ case = "upper" }) }
local logical = { augend.constant.new({ elements = { "and", "or" } }) }
local by_filetype = {
  javascript = js,
  javascriptreact = js,
  typescript = js,
  typescriptreact = js,
  vue = vim.list_extend(vim.deepcopy(js), css),
  css = css,
  scss = css,
  sass = css,
  lua = logical,
  python = logical,
  json = { augend.semver.alias.semver },
  markdown = {
    augend.constant.new({ elements = { "[ ]", "[x]" }, word = false, cyclic = true }),
    augend.misc.alias.markdown_header,
  },
}
for ft, extra in pairs(by_filetype) do
  by_filetype[ft] = vim.list_extend(vim.list_slice(extra), defaults)
end
dials:on_filetype(by_filetype)
local map = vim.keymap.set
map("n", "<C-a>", require("dial.map").inc_normal())
map("n", "<C-x>", require("dial.map").dec_normal())
map({ "n", "x" }, "y", "<Plug>(YankyYank)")
map({ "n", "x" }, "p", "<Plug>(YankyPutAfter)")
map({ "n", "x" }, "P", "<Plug>(YankyPutBefore)")
map("n", "[y", "<Plug>(YankyPreviousEntry)")
map("n", "]y", "<Plug>(YankyNextEntry)")
map({ "n", "x" }, "<leader>p", "<cmd>YankyRingHistory<cr>", { desc = "Open yank history" })
map("x", "<C-a>", require("dial.map").inc_visual())
map("x", "<C-x>", require("dial.map").dec_visual())

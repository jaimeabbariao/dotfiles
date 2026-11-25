local vscode = require("vscode")
local function action(keys, command, modes)
  vim.keymap.set(modes or "n", keys, function()
    vscode.call(command)
  end, { desc = command })
end

action("<leader>sw", "references-view.findReferences", { "n", "x" })
action("<leader>sg", "workbench.action.findInFiles")
action("<leader>ff", "workbench.action.quickOpen")
action("<leader><leader>", "workbench.action.quickOpen")
action("<leader>e", "workbench.action.toggleSidebarVisibility")
action("<S-h>", "workbench.action.previousEditor")
action("<S-l>", "workbench.action.nextEditor")
action("<leader>/", "workbench.action.findInFiles")
action("<leader>ss", "workbench.action.gotoSymbol")
for _, keys in ipairs({ "<leader>ft", "<leader>fT", "<C-/>" }) do
  action(keys, "workbench.action.terminal.toggleTerminal")
end

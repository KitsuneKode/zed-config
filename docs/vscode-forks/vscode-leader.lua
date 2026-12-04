-- Reference only, not loaded from here.
--
-- Drop-in body for setup_vscode_keymaps() in
-- ~/.config/nvim/lua/plugins/vscode-extend.lua (vscode-neovim in Cursor,
-- Devin and Antigravity IDE). Gives the same LazyVim leader as the Zed config.
--
-- Already provided by LazyVim's vscode extra, so NOT repeated here:
--   <leader><space>  <leader>/  <leader>ss  <leader>ft  <leader>fT  <c-/>  H  L
--
-- vscode.action() is async (fire and forget), vscode.call() waits for the
-- command to finish. Use call() when a second command depends on the first.

local vscode = require("vscode")

-- Which fork are we in? appName is product.json "nameLong":
-- "Cursor", "Devin - Next", and for Antigravity IDE check
-- Help > About and adjust the match below.
local function app_name()
  local ok, name = pcall(vscode.eval, "return vscode.env.appName")
  return ok and name or ""
end

-- Run the first id whose fork matches, else the portable fallback.
local function fork_action(ids, fallback)
  local name = app_name()
  for pattern, id in pairs(ids) do
    if name:find(pattern, 1, true) then
      return vscode.action(id)
    end
  end
  if fallback then
    vscode.action(fallback)
  end
end

local function setup_vscode_keymaps()
  local map = function(mode, lhs, rhs, desc)
    vim.keymap.set(mode, lhs, rhs, { desc = desc, silent = true })
  end
  local act = function(id)
    return function()
      vscode.action(id)
    end
  end

  -- Files / search (<leader><space> and <leader>/ come from the extra)
  map("n", "<leader>ff", act("workbench.action.quickOpen"), "Find files")
  map("n", "<leader>,", act("workbench.action.showAllEditors"), "Switch tab")
  map("n", "<leader>e", act("workbench.action.toggleSidebarVisibility"), "Toggle explorer")

  -- Buffers / windows
  map("n", "<leader>bd", act("workbench.action.closeActiveEditor"), "Close tab")
  map("n", "<leader>bo", act("workbench.action.closeOtherEditors"), "Close other tabs")
  map("n", "<leader>|", act("workbench.action.splitEditorRight"), "Split right")
  map("n", "<leader>-", act("workbench.action.splitEditorDown"), "Split down")

  -- Code (LazyVim sets these on LspAttach, which never fires inside VS Code)
  map({ "n", "x" }, "<leader>ca", act("editor.action.quickFix"), "Code action")
  map("n", "<leader>cr", act("editor.action.rename"), "Rename")
  map("n", "<leader>cf", act("editor.action.formatDocument"), "Format")
  map("x", "<leader>cf", act("editor.action.formatSelection"), "Format selection")
  map("n", "<leader>sS", act("workbench.action.showAllSymbols"), "Workspace symbols")
  map("n", "<leader>xx", act("workbench.actions.view.problems"), "Diagnostics")

  -- Git
  map("n", "<leader>gs", act("workbench.view.scm"), "Source control")
  map("n", "<leader>gg", function()
    vscode.call("workbench.action.terminal.new")
    vscode.call("workbench.action.terminal.sendSequence", { args = { text = "lazygit\r" } })
  end, "Lazygit")

  -- AI. toggleAuxiliaryBar is core VS Code and shows the chat side bar in
  -- Cursor and Devin. Fork-specific ids below were found in the installed
  -- apps; anything else: verify in Keyboard Shortcuts UI before adding.
  map({ "n", "x" }, "<leader>aa", act("workbench.action.toggleAuxiliaryBar"), "AI chat")
  map("n", "<leader>an", function()
    fork_action({
      ["Cursor"] = "composer.newAgentChat", -- in your Cursor keybindings.json
      ["Devin"] = "devin.newConversation", -- windsurf extension package.json
      -- ["Antigravity"] = "", -- verify in Keyboard Shortcuts UI
    })
  end, "New AI chat")
  map({ "n", "x" }, "<leader>ap", function()
    fork_action({
      ["Cursor"] = "aipopup.action.modal.generate", -- Cursor ctrl+k inline edit; verify in Keyboard Shortcuts UI
      ["Devin"] = "devin.prioritized.command.open", -- your Devin ctrl+k binding
      -- ["Antigravity"] = "", -- verify in Keyboard Shortcuts UI
    })
  end, "Inline AI edit")
end

-- Keep the existing autocmds in vscode-extend.lua that call this function:
--   User LazyVimKeymapsDefaults  and  VimEnter (deferred 100 ms).
return setup_vscode_keymaps

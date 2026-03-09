-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
vim.keymap.set("n", "<leader>bb", ":bprevious<CR>", { desc = "Buffer Back (Previous)" })
vim.keymap.set("n", "<leader>bn", ":bnext<CR>", { desc = "Buffer Next" })

-- Toggle spell language between English (en) and Swedish (sv) on F6
vim.keymap.set("n", "<F6>", function()
  if vim.o.spelllang == "en" then
    vim.o.spelllang = "sv"
    vim.notify("Set Swedish (sv)", vim.log.levels.INFO)
  else
    vim.o.spelllang = "en"
    vim.notify("Set English (en)", vim.log.levels.INFO)
  end
end, { desc = "Toggle spelllang between en and sv" })

-- Change the movment keys when in visual mode from alt+j, alt+k to shift+j and shift+k
-- Move selected lines down
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move Down", noremap = true, silent = true })
-- Move selected lines up
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move Up", noremap = true, silent = true })

-- Neo-tree
vim.keymap.set(
  "n",
  "<leader>ct",
  "<cmd>Neotree document_symbols toggle<cr>",
  { desc = "Toggle Document Symbols (Neo-tree)" }
)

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

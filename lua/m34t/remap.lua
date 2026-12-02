-- Keymaps and remaps of standard vim

vim.g.mapleader = " "

vim.keymap.set("n", "<leader>i", function()
	vim.diagnostic.open_float(nil, { focus = false, scope = "cursor" })
end, { desc = "Toggle diagnostics" })

vim.keymap.set("n", "]g", function()
  vim.diagnostic.jump({
    count = 1,
    on_jump = function ()
      vim.diagnostic.open_float()
    end
  })
	vim.diagnostic.open_float(nil, { focus = false, scope = "cursor" })
end, { desc = "Jump to next error" })

vim.keymap.set("n", "[g", function()
  vim.diagnostic.jump({
    count = -1,
    on_jump = function ()
      vim.diagnostic.open_float()
    end
  })
end, { desc = "Jump to prev error" })

vim.keymap.set("n", "<leader>d", function()
  vim.lsp.buf.definition()
end, { desc = "Jump to definition of word under the cursor" })

vim.keymap.set("n", "<leader>r", function()
  vim.lsp.buf.references()
end, { desc = "Jump to references of word under the cursor" })

vim.keymap.set("n", "<leader>pc", function()
  vim.fn.setreg("+", vim.fn.expand("%:."))
end, { desc = "Copy relative path to current file" })

vim.keymap.set("n", "<leader>rn", function()
  local old = vim.fn.expand("<cword>")
  local new = vim.fn.input("Rename in buffer: ", old)
  if new == "" or new == old then return end

  vim.cmd("%s/\\<" .. vim.fn.escape(old, "/\\") .. "\\>/" .. vim.fn.escape(new, "/\\&") .. "/gc")
end, { desc = "Replace word under the cursor with prompted string" })

vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)
vim.keymap.set("n", "<leader>pcw", "\"+yiw", { desc = "Copy word under the cursor to clipboard" })
vim.keymap.set("n", "<leader>n", "<cmd>noh<CR>", { desc = "Remove highlight" })
vim.keymap.set("x", "<leader>p", "\"_dP", { desc = "Replace selected in visual, but dont change register" })
vim.keymap.set("t", "<ESC>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

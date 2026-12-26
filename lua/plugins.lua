-- File type icons. The second line lets the tree and the top row use them.
require("mini.icons").setup()
MiniIcons.mock_nvim_web_devicons()

-- Finder
local fzf = require("fzf-lua")
vim.keymap.set("n", "<leader>ff", fzf.files, { desc = "Find files" })
vim.keymap.set("n", "<leader>fg", fzf.live_grep, { desc = "Search text in all files" })
vim.keymap.set("n", "<leader>fb", fzf.buffers, { desc = "List open files" })

-- File tree
require("nvim-tree").setup()

-- :Lex opens Vim's own file list on the left. Here it opens this tree instead.
vim.api.nvim_create_user_command("Lex", function()
  require("nvim-tree.api").tree.toggle({ find_file = true })
  -- When the tree closes, go to the code rather than the terminal
  if vim.bo.buftype == "terminal" then
    vim.cmd("wincmd k | stopinsert")
  end
end, { desc = "File tree" })
vim.keymap.set("n", "<leader>e", "<cmd>Lex<CR>", { desc = "File tree" })

-- Open files at the top
require("bufferline").setup({
  options = {
    show_buffer_close_icons = false, -- no mouse buttons for closing
    show_close_icon = false,
    offsets = { { filetype = "NvimTree" } }, -- start the row beside the tree
  },
})

-- Close brackets and quotes
require("mini.pairs").setup()

-- Status line
require("mini.statusline").setup()

-- Line along the block the cursor is in
require("mini.indentscope").setup()

-- Git changes in the file. A hunk is one group of changed lines.
vim.keymap.set("n", "]h", "<cmd>Gitsigns next_hunk<CR>", { desc = "Next git change" })
vim.keymap.set("n", "[h", "<cmd>Gitsigns prev_hunk<CR>", { desc = "Previous git change" })
vim.keymap.set("n", "<leader>hp", "<cmd>Gitsigns preview_hunk<CR>", { desc = "Show the old text" })
vim.keymap.set("n", "<leader>hr", "<cmd>Gitsigns reset_hunk<CR>", { desc = "Undo this git change" })

-- Show which keys can come next
require("which-key").setup()

-- Databases
vim.g.db_ui_execute_on_save = 0 -- autosave must never run a query
vim.keymap.set("n", "<leader>d", "<cmd>DBUIToggle<CR>", { desc = "Databases" })

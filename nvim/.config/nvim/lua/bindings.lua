-- Built in bindings
vim.api.nvim_set_keymap("n", "<space>", "za", {})
vim.api.nvim_set_keymap("n", "<C-N>", ":noh<cr>", {})

vim.api.nvim_set_keymap("n", "<C-T>", ":tabnew<cr>", {})
vim.api.nvim_set_keymap("n", "<C-Q>", ":tabc<cr>", {})

vim.keymap.set("n", "<leader>x", "<cmd>close<CR>", { silent = true, desc = "Close current pane" })

vim.api.nvim_set_keymap("n", "<C-J>", "<C-W>j", { noremap = true })
vim.api.nvim_set_keymap("n", "<C-K>", "<C-W>k", { noremap = true })
vim.api.nvim_set_keymap("n", "<C-L>", "<C-W>l", { noremap = true })
vim.api.nvim_set_keymap("n", "<C-H>", "<C-W>h", { noremap = true })

vim.api.nvim_set_keymap("n","<leader>T", "j:s# #,#g<CR>:noh<CR>", {})
vim.api.nvim_set_keymap("n","<leader>b", ":CocCommand editor.action.formatDocument<CR>", {})

-- FZF
vim.api.nvim_set_keymap("n", "<leader>co", ":CO<cr>", {silent = true})
vim.api.nvim_set_keymap("n", "<leader>ses", ":SE<CR>", {})
vim.api.nvim_set_keymap("n", "<leader>N", ":Windows<CR>", {})
vim.api.nvim_set_keymap("n", "<C-G>", ":Rg<cr>", {})
vim.api.nvim_set_keymap("n", "<leader>rg", ":Rg <C-R><C-W><cr>", {silent = true})
vim.api.nvim_set_keymap("n", "F", ":FZF<cr>", {})
vim.api.nvim_set_keymap("n", "B", ":Buffers<cr>", {})
vim.api.nvim_set_keymap("v", "<C-_>", "gc", {})

-- NerdTree
vim.api.nvim_set_keymap("n", "<leader>N", "<ESC>:NERDTree<CR>", {})

-- Go
vim.api.nvim_set_keymap("n", "<leader>f", ":GoFmt", {})

-- Unite
vim.api.nvim_set_keymap("n", "'", ":Unite buffer -start-insert -ignorecase<CR>", {})
vim.api.nvim_set_keymap("n", "B", ":Buffers<cr>", {})

-- Git
vim.api.nvim_set_keymap("n", "gb", ":Git blame<cr>", {})
vim.api.nvim_set_keymap("n", "gs", ":Git show<cr>", {})
vim.api.nvim_set_keymap("n", "gss", ":Git show<C-R><C-W><cr>", {})
vim.api.nvim_set_keymap("n", "gl", ":Git log -n10<cr>", {})

-- Python

-- coc
vim.keymap.set('n', 'K', function()
    if vim.fn['coc#rpc#ready']() then
        vim.fn.CocActionAsync('doHover')
    else
        vim.api.nvim_feedkeys('K', 'n', false)
    end
end, { silent = true, desc = 'Show hover docs' })
vim.api.nvim_set_keymap("n", "gd", "<Plug>(coc-definition)", {silent = true})
vim.api.nvim_set_keymap("n", "gy", "<Plug>(coc-type-definition)", {silent = true})
vim.api.nvim_set_keymap("n", "gi", "<Plug>(coc-implementation)", {silent = true})
vim.api.nvim_set_keymap("n", "gr", "<Plug>(coc-references)", {silent = true})
vim.keymap.set('n', '<C-/>', 'gcc', { remap = true })
vim.keymap.set('v', '<C-/>', 'gc',  { remap = true })

vim.api.nvim_create_user_command("GDP", function()
  local commit_count = vim.fn.systemlist(
    string.format("gh pr view --json commits --jq '.commits | length'", prnum)
  )[1]
  commit_count = tonumber(commit_count) or 0
  if commit_count <= 0 then
    print("No commits found in PR")
    return
  end
  local base_ref = string.format("HEAD~%d", commit_count)
  vim.cmd(string.format("Git difftool -y %s", base_ref))
end, { nargs = 0 })
vim.api.nvim_set_keymap("n", "<leader>cc", "<cmd>lua require('agent').toggle_agent()<CR>", {silent = true, desc = "Toggle Agent"})
vim.api.nvim_set_keymap("n", "<leader>cf", ":AgentFile<CR>", {silent = true, desc = "Agent with current file"})
vim.api.nvim_set_keymap("n", "<leader>cF", ":AgentFloat<CR>", {silent = true, desc = "Agent in floating window"})
vim.api.nvim_set_keymap("v", "<leader>cs", ":<C-U>lua require('agent').send_selection_to_agent()<CR>", {silent = true, desc = "Send selection to Agent"})

vim.api.nvim_set_keymap("n", "<leader>e", "<cmd>Neotree toggle<CR>", { desc = "Explorer" })

-- Window jumps
for i = 1, 9 do
    vim.keymap.set('n', '<leader>w' .. i, '<cmd>' .. i .. 'wincmd w<cr>', { silent = true, desc = 'Jump to window ' .. i })
end

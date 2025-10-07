-- Set leader key to space
vim.g.mapleader = " "

local map = vim.keymap.set

-- General
map("n", "qq", ":q<cr>", { desc = "Safe quite" })
map("n", "gx", ":!open <C-r><C-a><CR>") -- open URL under cursor
map("n", "<esc>", ":nohlsearch<CR>:echo<CR>")
map("t", "<esc>", "<C-\\><C-n>", { desc = "Normal Mode" })

-- Oil (see actions in oli.lua)
map("n", "<leader>e", require("oil").toggle_float, { desc = "Toggle Oil File Manager", remap = false })
map("n", "<leader>oo", "<cmd>lua require('oil').open_float('.')<CR>", { desc = "Open Oil File Manager" })
map("n", "<leader>o.", require("oil").toggle_hidden, { desc = "Show/Hide hidden files" })

-- Windows
map("n", "<C-h>", "<C-w>h", { desc = "Go to Left Window", remap = true })
map("n", "<C-j>", "<C-w>j", { desc = "Go to Lower Window", remap = true })
map("n", "<C-k>", "<C-w>k", { desc = "Go to Upper Window", remap = true })
map("n", "<C-l>", "<C-w>l", { desc = "Go to Right Window", remap = true })

map("n", "<leader>wb", ":highlight Normal guibg=#111111<cr>", { desc = "Set Black BG" })

map("n", "<leader>w-", "<C-W>s", { desc = "Split Window Below", remap = true })
map("n", "<leader>w|", "<C-W>v", { desc = "Split Window Right", remap = true })
map("n", "<leader>wx", "<C-W>c", { desc = "Delete Window", remap = true })
map("n", "<leader>wh", "<cmd>vertical resize +5<cr>", { desc = "Iccrease window width", remap = true })
map("n", "<leader>wl", "<cmd>vertical resize -5<cr>", { desc = "Decrease window width", remap = true })
map("n", "<leader>w=", "<C-W>=", { desc = "Euqalize windows", remap = true })

-- Tabs
map("n", "<leader>to", ":tabnew<CR>", { desc = "Open a new tab", remap = false })
map("n", "<S-t>", ":tabn<CR>", { desc = "Next tab", remap = false })
-- map("n", "<leader>tp", ":tabp<CR>") -- previous tab
map("n", "<leader>tx", ":tabclose<CR>", { desc = "Close a tab", remap = false })

-- Buffers
-- map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Prev Buffer" })
map("n", "<S-b>", "<cmd>bnext<cr>", { desc = "Next Buffer" })
map("n", "<leader>bx", "<cmd>bd<cr>", { desc = "Delete Buffer and Window" })

-- Terminal
map("n", "<C-t>", ":ToggleTerm size=60 direction=vertical<CR>", { desc = "Toggle Terminal" })

-- Telescope
map('n', '<leader>ff', require('telescope.builtin').find_files, { desc = "Fuzzy find files in project" })
map('n', '<leader>fg', require('telescope.builtin').live_grep, { desc = "Grep file contents in project" })
map('n', '<leader>fb', require('telescope.builtin').buffers, { desc = "Fuzzy find open buffers" })
map('n', '<leader>fh', require('telescope.builtin').help_tags, { desc = "Fuzzy find help tags" })
map('n', '<leader>fs', require('telescope.builtin').current_buffer_fuzzy_find,
  { desc = "Fuzzy find in current file buffer" })
map('n', '<leader>fo', require('telescope.builtin').lsp_document_symbols, { desc = "Fuzzy find LSP/class symbols" })
map('n', '<leader>fi', require('telescope.builtin').lsp_incoming_calls, { desc = "Fuzzy find LSP/incoming calls" })


map('n', '<leader>fm', function()
    require('telescope.builtin').treesitter({ symbols = { 'function', 'method' } })
  end,
  { desc = "Fuzzy find methods in current class" })


-- Diagnostics
local diagnostic_goto = function(next, severity)
  local go = next and vim.diagnostic.goto_next or vim.diagnostic.goto_prev
  severity = severity and vim.diagnostic.severity[severity] or nil
  return function()
    go({ severity = severity })
  end
end
map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line Diagnostics" })
map("n", "]d", diagnostic_goto(true), { desc = "Next Diagnostic" })
map("n", "[d", diagnostic_goto(false), { desc = "Prev Diagnostic" })
map("n", "]e", diagnostic_goto(true, "ERROR"), { desc = "Next Error" })
map("n", "[e", diagnostic_goto(false, "ERROR"), { desc = "Prev Error" })
map("n", "]w", diagnostic_goto(true, "WARN"), { desc = "Next Warning" })
map("n", "[w", diagnostic_goto(false, "WARN"), { desc = "Prev Warning" })

-- GIT
-- Gitsigns
--map("n", "<leader>gg", ":LazyGit<cr>")
map("n", "<leader>gh", ":Gitsigns preview_hunk<cr>")
map("n", "<leader>gr", ":Gitsigns reset_hunk<cr>")
map("n", "]h", ":Gitsigns nav_hunk next<cr>")
map("n", "[h", ":Gitsigns nav_hunk prev<cr>")

-- Diffview
--map("n", "<leader>cc", ":diffput<CR>")   -- put diff from current to other during diff
--map("n", "<leader>cj", ":diffget 1<CR>") -- get diff from left (local) during merge
--map("n", "<leader>ck", ":diffget 3<CR>") -- get diff from right (remote) during merge

-- use [c and [c to navigate diffs (vim built in), see :h jumpto-diffs
-- use ]x and [x to navigate conflicts

map("n", "<leader>gdc", ":DiffviewOpen origin/main...HEAD", { desc = "Compare commits" })
map("n", "<leader>b", ":DiffviewToggleFiles<cr>", { desc = "Toggle Files Tree" })
map("n", "<leader>gdd", ":DiffviewClose<CR>", { desc = "Close Diffview tab" })
map("n", "<leader>gdh", ":DiffviewFileHistory %<CR>", { desc = "File history" })
map("n", "<leader>gdH", ":DiffviewFileHistory<CR>", { desc = "Repo history" })
map("n", "<leader>gdm", ":DiffviewOpen<CR>", { desc = "Solve merge conflicts" })
map("n", "<leader>gdo", ":DiffviewOpen main", { desc = "DiffviewOpen" })
map("n", "<leader>gdp", ":DiffviewOpen origin/main...HEAD --imply-local", { desc = "Review current PR" })
map("n", "<leader>gdP", ":DiffviewFileHistory --range=origin/main...HEAD --right-only --no-merges",
  { desc = "Review current PR (per commit)" })

-- Quickfix keymaps
map("n", "<leader>qo", ":copen<CR>")  -- open quickfix list
map("n", "<leader>qf", ":cfirst<CR>") -- jump to first quickfix list item
map("n", "<leader>qn", ":cnext<CR>")  -- jump to next quickfix list item
map("n", "<leader>qp", ":cprev<CR>")  -- jump to prev quickfix list item
map("n", "<leader>ql", ":clast<CR>")  -- jump to last quickfix list item
map("n", "<leader>qc", ":cclose<CR>") -- close quickfix list

-- LSP
map('n', '<leader>lg', '<cmd>lua vim.lsp.buf.hover()<CR>')
map('n', '<leader>ld', '<cmd>lua vim.lsp.buf.definition()<CR>')
map('n', '<leader>lD', '<cmd>lua vim.lsp.buf.declaration()<CR>')
map('n', '<leader>li', '<cmd>lua vim.lsp.buf.implementation()<CR>')
map('n', '<leader>lt', '<cmd>lua vim.lsp.buf.type_definition()<CR>')
map('n', '<leader>lr', '<cmd>lua vim.lsp.buf.references()<CR>')
map('n', '<leader>ls', '<cmd>lua vim.lsp.buf.signature_help()<CR>')
map('n', '<leader>rr', '<cmd>lua vim.lsp.buf.rename()<CR>')
map('n', '<leader>lf', '<cmd>lua vim.lsp.buf.format({async = true})<CR>')
map('v', '<leader>lf', '<cmd>lua vim.lsp.buf.format({async = true})<CR>')
map('n', '<leader>la', '<cmd>lua vim.lsp.buf.code_action()<CR>')
map('n', '<leader>ll', '<cmd>lua vim.diagnostic.open_float()<CR>')
map('n', '<leader>lp', '<cmd>lua vim.diagnostic.goto_prev()<CR>')
map('n', '<leader>ln', '<cmd>lua vim.diagnostic.goto_next()<CR>')
map('n', '<leader>lx', '<cmd>lua vim.lsp.buf.document_symbol()<CR>')
map('i', '<C-Space>', '<cmd>lua vim.lsp.buf.completion()<CR>')

-- Filetype-specific keymaps (these can be done in the ftplugin directory instead if you prefer)
map("n", '<leader>lo', function()
    if vim.bo.filetype == 'python' then
      --vim.api.nvim_command('PyrightOrganizeImports')
      vim.cmd("Isort")
    end
  end,
  { desc = "Organize imports (*.py)" })

map("n", '<leader>tc', function()
  if vim.bo.filetype == 'python' then
    require('dap-python').test_class();
  end
end)

map("n", '<leader>tm', function()
  if vim.bo.filetype == 'python' then
    require('dap-python').test_method();
  end
end)

-- Debugging
map("n", "<leader>bb", "<cmd>lua require'dap'.toggle_breakpoint()<cr>")
map("n", "<leader>bc", "<cmd>lua require'dap'.set_breakpoint(vim.fn.input('Breakpoint condition: '))<cr>")
map("n", "<leader>bl", "<cmd>lua require'dap'.set_breakpoint(nil, nil, vim.fn.input('Log point message: '))<cr>")
map("n", '<leader>br', "<cmd>lua require'dap'.clear_breakpoints()<cr>")
map("n", '<leader>ba', '<cmd>Telescope dap list_breakpoints<cr>')
map("n", "<leader>dc", "<cmd>lua require'dap'.continue()<cr>")
map("n", "<leader>dj", "<cmd>lua require'dap'.step_over()<cr>")
map("n", "<leader>dk", "<cmd>lua require'dap'.step_into()<cr>")
map("n", "<leader>do", "<cmd>lua require'dap'.step_out()<cr>")
map("n", '<leader>dd', function()
  require('dap').disconnect(); require('dapui').close();
end)
map("n", '<leader>dt', function()
  require('dap').terminate(); require('dapui').close();
end)
map("n", "<leader>dr", "<cmd>lua require'dap'.repl.toggle()<cr>")
map("n", "<leader>dl", "<cmd>lua require'dap'.run_last()<cr>")
map("n", '<leader>di', function() require "dap.ui.widgets".hover() end)
map("n", '<leader>d?', function()
  local widgets = require "dap.ui.widgets"; widgets.centered_float(widgets.scopes)
end)
map("n", '<leader>df', '<cmd>Telescope dap frames<cr>')
map("n", '<leader>dh', '<cmd>Telescope dap commands<cr>')
map("n", '<leader>de', function() require('telescope.builtin').diagnostics({ default_text = ":E:" }) end)

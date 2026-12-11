vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.keymap.set('v', "J", ":m '>+1<CR>gv=gv", { desc = 'Move selected lines down' })
vim.keymap.set('v', "K", ":m '<-2<CR>gv=gv", { desc = 'Move selected lines up' })

vim.keymap.set('v', "<", "<gv", { desc = 'Shift selected lines left' })
vim.keymap.set('v', ">", ">gv", { desc = 'Shift selected lines' })
-- Set to true if you have a Nerd Font installed and selected in the terminal
vim.g.have_nerd_font = true

-- [[ Setting options ]]
-- See `:help vim.opt`
-- NOTE: You can change these options as you wish!
--  For more options, you can see `:help option-list`

-- Make line numbers default

-- [[ Basic Keymaps ]]
--  See `:help vim.keymap.set()`

-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Diagnostic keymaps
vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
-- is not what someone will guess without a bit more experience.
--
-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- TIP: Disable arrow keys in normal mode
vim.keymap.set('n', '<left>', '<cmd>echo "Use h to move!!"<CR>')
vim.keymap.set('n', '<right>', '<cmd>echo "Use l to move!!"<CR>')
vim.keymap.set('n', '<up>', '<cmd>echo "Use k to move!!"<CR>')
vim.keymap.set('n', '<down>', '<cmd>echo "Use j to move!!"<CR>')

-- Keybinds to make split navigation easier.
--  Use CTRL+<hjkl> to switch between windows
--
--  See `:help wincmd` for a list of all window commands
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

-- Duplicate line in normal mode
vim.keymap.set('n', '<leader>d', 'yyp', { desc = 'Duplicate line' })

-- Duplicate selected lines in visual mode
vim.keymap.set('v', '<leader>d', 'y`>p', { desc = 'Duplicate selected lines' })

-- Splits
vim.keymap.set('n', '<leader>sv', '<cmd>vsplit<CR>', { desc = '[S]plit window [v]ertically' })
vim.keymap.set('n', '<leader>sh', '<cmd>split<CR>', { desc = '[S]plit window [h]orizontally' })
vim.keymap.set('n', '<leader>sx', '<cmd>close<CR>', { desc = '[S]plit close ([x])' })

-- Tabs
vim.keymap.set('n', '<leader>tn', '<cmd>tabnew<CR>', { desc = '[T]ab [n]ew' })
vim.keymap.set('n', '<leader>tc', '<cmd>tabclose<CR>', { desc = '[T]ab [c]lose' })
vim.keymap.set('n', '<leader>tl', '<cmd>tabnext<CR>', { desc = '[T]ab next' })
vim.keymap.set('n', '<leader>th', '<cmd>tabprevious<CR>', { desc = '[T]ab previous' })

-- Save all modified buffers
vim.keymap.set('n', '<leader>wa', '<cmd>wall<CR>', { desc = '[W]rite [a]ll modified files' })

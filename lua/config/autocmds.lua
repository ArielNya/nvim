-- Auto commands
local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd

-- General autocmds
local general = augroup("general", { clear = true })

-- Highlight on yank
autocmd("TextYankPost", {
  group = general,
  callback = function()
    vim.highlight.on_yank({ timeout = 300 })
  end,
})

-- Resize splits on window resize
autocmd("VimResized", {
  group = general,
  command = "tabdo wincmd =",
})

-- Auto-create parent directories on save
autocmd("BufWritePre", {
  group = general,
  callback = function(args)
    local dir = vim.fn.fnamemodify(args.file, ":p:h")
    vim.fn.mkdir(dir, "p")
  end,
})

-- Close neo-tree when it's the last window
autocmd("BufEnter", {
  group = augroup("neo_tree", { clear = true }),
  pattern = "neo-tree",
  callback = function()
    local wins = vim.api.nvim_list_wins()
    if #wins == 1 and vim.bo.filetype == "neo-tree" then
      vim.cmd("quit")
    end
  end,
})

-- Auto-refresh files changed externally
autocmd({ "FocusGained", "TermClose", "TermLeave" }, {
  group = general,
  command = "checktime",
})

-- Show cursor line only in active window
autocmd({ "InsertLeave", "WinEnter" }, {
  group = augroup("cursorline", { clear = true }),
  command = "set cursorline",
})
autocmd({ "InsertEnter", "WinLeave" }, {
  group = augroup("cursorline", { clear = true }),
  command = "set nocursorline",
})

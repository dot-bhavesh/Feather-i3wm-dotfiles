-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.keymap.set("n", "<leader>r", function()
  -- 1. Only run if it's a Python file
  if vim.bo.filetype ~= "python" then
    vim.notify("Not a Python file!", vim.log.levels.WARN)
    return
  end

  -- 2. Save the file and get the absolute path
  vim.cmd("write")
  local file = vim.fn.expand("%:p")
  local is_win = vim.fn.has("win32") == 1
  local py_cmd = is_win and "python" or "python3"
  local cmd = py_cmd .. " " .. vim.fn.shellescape(file)

  -- 3. Create a centered floating window
  local buf = vim.api.nvim_create_buf(false, true)
  local width = math.floor(vim.o.columns * 0.8)
  local height = math.floor(vim.o.lines * 0.8)
  
  vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = width,
    height = height,
    col = math.floor((vim.o.columns - width) / 2),
    row = math.floor((vim.o.lines - height) / 2),
    style = "minimal",
    border = "rounded"
  })

  -- 4. Open a persistent default shell
  vim.cmd("terminal")

  -- 5. Automatically "type" the python command into the shell and press Enter
  vim.defer_fn(function()
    local chan = vim.b.terminal_job_id
    if chan then
      vim.fn.chansend(chan, cmd .. "\r")
    end
  end, 200) -- 200ms delay ensures the shell is fully open before typing

  -- 6. Put you in terminal mode automatically
  vim.cmd("startinsert")
end, { desc = "Run Python in Floating Shell" })

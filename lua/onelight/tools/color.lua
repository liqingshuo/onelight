-- 1. :setset runtimepath+=.
-- 2. :source %
--]]
local hsluv =  require("onelight.utils.hsluv")

local is_valid_rgb_format = function (s)
  local pattern = "^#([%da-fA-F][%da-fA-F])([%da-fA-F][%da-fA-F])([%da-fA-F][%da-fA-F])$"
  return string.match(s, pattern)
end

local warn_message = function ()
  vim.notify("Not a valid RGB format!", vim.log.levels.WARN)
end

local function hex_to_hsluv()
  local row, col = unpack(vim.api.nvim_win_get_cursor(0))
  local line = vim.api.nvim_get_current_line()
  local start_col = col + 1
  local end_col = col + 1

  -- find start position
  while start_col > 0 and line:sub(start_col, start_col) ~= '"' do
    start_col = start_col - 1
  end
  if start_col == 0 then
    warn_message()
    return
  end

  -- find end position
  while end_col <= #line and line:sub(end_col, end_col) ~= '"' do
    end_col = end_col + 1
  end
  if end_col > #line then
    warn_message()
    return
  end

  -- check if it is a valid RGB format
  if not is_valid_rgb_format(line:sub(start_col+1, end_col-1)) then
    warn_message()
    return
  end


  local h, s, l = unpack(hsluv.hex_to_hsluv(line:sub(start_col+1, end_col-1)))
  local hsluv_str = string.format("hsluv(%d, %d, %d)", h, s, l)
  local new_line = line:sub(1, start_col-1) .. hsluv_str .. line:sub(end_col+1)
  vim.api.nvim_set_current_line(new_line)


  -- local current_word = line:sub(start_col, end_col)

  -- return current_word
end

-- Example command to print the current word
vim.api.nvim_create_user_command('HexToHsluv', function()
    hex_to_hsluv()
end, {})

-- Auto source
vim.api.nvim_create_augroup("AutoSourceColorTool", { clear = true })

-- 设置自动命令，监控 Lua 文件的写入事件
local current_path = vim.fn.expand("%:p")
vim.api.nvim_create_autocmd("BufWritePost", {
    group = "AutoSourceColorTool",
    pattern = "*.lua",
    callback = function()
        if vim.fn.expand("%:p") == current_path then
            vim.cmd("source %")
            vim.notify("Reloaded " .. vim.fn.expand("%"))
        end
    end,
})

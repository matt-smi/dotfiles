-- Colors come from the wallpaper: set-wall writes this file.
local dir = vim.fn.expand("~/.local/state/wallpaper-theme")

-- Darken the terminal's background while Neovim is open (OSC 11), and reset it
-- on the way out (OSC 111). It stays as see-through as the terminal's own.
local function set_bg()
  if vim.g.wallpaper_bg then
    vim.api.nvim_ui_send("\027]11;" .. vim.g.wallpaper_bg .. "\027\\")
  end
end

local function reset_bg()
  vim.api.nvim_ui_send("\027]111\027\\")
end

vim.api.nvim_create_autocmd({ "UIEnter", "VimResume" }, { callback = set_bg })
vim.api.nvim_create_autocmd({ "VimLeavePre", "VimSuspend" }, { callback = reset_bg })

local function load_colors()
  local file = dir .. "/nvim.lua"
  if vim.uv.fs_stat(file) then
    pcall(dofile, file)
    set_bg()
  end
end

vim.opt.termguicolors = true
load_colors()

-- Recolor open editors when set-wall rewrites the file.
vim.fn.mkdir(dir, "p")
local watcher = assert(vim.uv.new_fs_event())
local timer = assert(vim.uv.new_timer())
watcher:start(dir, {}, function(_, name)
  if name == "nvim.lua" then
    timer:start(200, 0, vim.schedule_wrap(load_colors))
  end
end)

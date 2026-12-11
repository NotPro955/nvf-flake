-- Follow Ryoku's wallpaper palette (adapted from Ryoku's own Neovim config)
local uv = vim.uv or vim.loop
local dir = (vim.env.XDG_CACHE_HOME or vim.fn.expand("~/.cache")) .. "/ryoku"
local file = dir .. "/colors.json"

local function palette()
  local f = io.open(file, "r")
  if not f then return nil end
  local raw = f:read("*a")
  f:close()
  local ok, p = pcall(vim.json.decode, raw)
  if ok and type(p) == "table" and p.color0 then return p end
end

require("tokyonight").setup({
  style = "night",
  on_colors = function(c)
    local p = palette()
    if not p then return end -- no Ryoku palette: plain tokyonight
    c.bg, c.bg_dark, c.bg_float = p.color0, p.color0, p.color0
    c.bg_popup, c.bg_sidebar, c.bg_statusline = p.color0, p.color0, p.color0
    c.fg, c.fg_dark, c.fg_gutter, c.comment = p.color7, p.color8, p.color8, p.color8
    c.red, c.green, c.yellow = p.color1, p.color2, p.color3
    c.blue, c.magenta, c.cyan = p.color4, p.color5, p.color6
    c.purple, c.teal, c.orange = p.color5, p.color6, p.color3
  end,
})

local function apply() vim.cmd.colorscheme("tokyonight-night") end
apply()

-- Repaint as soon as Ryoku rewrites the palette
local watcher, timer = uv.new_fs_event(), uv.new_timer()
watcher:start(dir, {}, function(_, name)
  if name == "colors.json" then
    timer:start(200, 0, vim.schedule_wrap(apply))
  end
end)

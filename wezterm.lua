-- Pull in the wezterm API
local wezterm = require 'wezterm'

-- This will hold the configuration.
local config = wezterm.config_builder()
config.default_prog = { 'powershell.exe', '-NoLogo' }
-- This is where you actually apply your config choices.
-- 定義快捷鍵
config.keys = {
  -- 垂直分割 (向右分割)
  {
    key = 'h',
    mods = 'CTRL|ALT',
    action = wezterm.action.SplitHorizontal { domain = 'CurrentPaneDomain' },
  },
  -- 水平分割 (向下分割)
  {
    key = 'v',
    mods = 'CTRL|ALT',
    action = wezterm.action.SplitVertical { domain = 'CurrentPaneDomain' },
  },
  -- 關閉當前分欄 (Pane)
  {
    key = 'w',
    mods = 'CTRL|ALT',
    action = wezterm.action.CloseCurrentPane { confirm = true },
  },
  {
    key = 'UpArrow',
    mods = 'SHIFT',
    action = wezterm.action.ScrollByLine(-3),
  },
  -- 向下捲動 3 行 (模擬滾輪向下撥一下)
  {
    key = 'DownArrow',
    mods = 'SHIFT',
    action = wezterm.action.ScrollByLine(3),
  },
}

for i = 0, 9 do
  -- 這裡可以放切換 Tab 的邏輯，但我們先看方向鍵
end

-- 快速切換 Pane
table.insert(config.keys, { key = 'LeftArrow', mods = 'ALT', action = wezterm.action.ActivatePaneDirection 'Left' })
table.insert(config.keys, { key = 'RightArrow', mods = 'ALT', action = wezterm.action.ActivatePaneDirection 'Right' })
table.insert(config.keys, { key = 'UpArrow', mods = 'ALT', action = wezterm.action.ActivatePaneDirection 'Up' })
table.insert(config.keys, { key = 'DownArrow', mods = 'ALT', action = wezterm.action.ActivatePaneDirection 'Down' })
-- For example, changing the initial geometry for new windows:
config.initial_cols = 120
config.initial_rows = 28

-- or, changing the font size and color scheme.
config.font_size = 10
config.color_scheme = 'AdventureTime'

-- Finally, return the configuration to wezterm:
return config
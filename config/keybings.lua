return function(wezterm, config)
  config.keys = {
    -- 全屏
    { key = 'Enter',      mods = 'CTRL',  action = wezterm.action.ToggleFullScreen },
    --禁用特定按键的默认绑定
    --禁用 Super+Enter 的默认行为
    { key = 'n',          mods = 'SUPER', action = wezterm.action.DisableDefaultAssignment },
    { key = 'z',          mods = 'CTRL',  action = wezterm.action.DisableDefaultAssignment },
    -- 在当前窗口新建标签页
    { key = 'n',          mods = 'SUPER', action = wezterm.action.SpawnTab("DefaultDomain") },
    -- 显示标签页导航器（类似标签页切换菜单）
    { key = 'v',          mods = 'SUPER', action = wezterm.action.ShowTabNavigator },
    -- Alt+w：关闭当前窗格，需要确认（防止误关闭）
    { key = 'q',          mods = 'SUPER', action = wezterm.action.CloseCurrentPane { confirm = true } },
    -- 创建新窗口（不是标签页）
    -- { key = 'a',          mods = 'SUPER', action = wezterm.action.SpawnWindow },
    -- 水平分割当前窗格（左右分屏）
    { key = 'j',          mods = 'SUPER', action = wezterm.action.SplitHorizontal { domain = "CurrentPaneDomain" } },
    -- 垂直分割当前窗格（上下分屏）
    { key = 'l',          mods = 'SUPER', action = wezterm.action.SplitVertical { domain = "CurrentPaneDomain" } },
    -- 切换到左边窗格
    { key = 'h',          mods = 'ALT',   action = wezterm.action.ActivatePaneDirection("Left") },
    -- 切换到下边窗格
    { key = 'l',          mods = 'ALT',   action = wezterm.action.ActivatePaneDirection("Down") },
    -- 切换到上边窗格
    { key = 'k',          mods = 'ALT',   action = wezterm.action.ActivatePaneDirection("Up") },
    -- 切换到右边窗格
    { key = 'j',          mods = 'ALT',   action = wezterm.action.ActivatePaneDirection("Right") },
    -- 向左调整窗格大小（向左扩大5个单元格）
    { key = 'LeftArrow',  mods = 'ALT',   action = wezterm.action.AdjustPaneSize { "Left", 5 } },
    -- 向下调整窗格大小（向左扩大5个单元格）
    { key = 'DownArrow',  mods = 'ALT',   action = wezterm.action.AdjustPaneSize { "Down", 5 } },
    -- 向上调整窗格大小（向左扩大5个单元格）
    { key = 'UpArrow',    mods = 'ALT',   action = wezterm.action.AdjustPaneSize { "Up", 5 } },
    -- 向右调整窗格大小（向左扩大5个单元格）
    { key = 'RightArrow', mods = 'ALT',   action = wezterm.action.AdjustPaneSize { "Right", 5 } },
    -- 切换到下一个标签页（向右切换）
    { key = '.',          mods = 'SUPER', action = wezterm.action.ActivateTabRelative(1) },
    -- 切换到上一个标签页（向左切换）
    { key = ',',          mods = 'SUPER', action = wezterm.action.ActivateTabRelative(-1) }
  }
end

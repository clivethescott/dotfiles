-- Terminal keybindings migrated to Rex.
-- cmd+k remains the Rex session picker by user choice.

-- tmux
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+a>ctrl+r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")
-- ~/.config/tmux/tmux.conf:40
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })
-- ~/.config/tmux/tmux.conf:41
rex.bind("ctrl+l", "pane.send_key", { key = "ctrl+l" })
-- ~/.config/tmux/tmux.conf:42
rex.bind("ctrl+a>r", "client.config.reload")
-- ~/.config/tmux/tmux.conf:47
rex.bind("ctrl+a>0", "session.switch")
-- ~/.config/tmux/tmux.conf:48
rex.bind("ctrl+a>shift+s", "session.switch")
-- ~/.config/tmux/tmux.conf:49
rex.bind("alt+p", "client.tab.previous")
-- ~/.config/tmux/tmux.conf:50
rex.bind("alt+n", "client.tab.next")
-- ~/.config/tmux/tmux.conf:52
rex.bind("ctrl+a>c", "client.tab.new")
-- ~/.config/tmux/tmux.conf:53
rex.bind("ctrl+a>shift+c", "client.tab.new")
-- ~/.config/tmux/tmux.conf:54
rex.bind("ctrl+a>g", "client.tab.new")
-- ~/.config/tmux/tmux.conf:56
rex.bind("ctrl+a>,", "client.tab.rename")
-- ~/.config/tmux/tmux.conf:61
rex.bind("ctrl+a>q", "pane.close")
-- ~/.config/tmux/tmux.conf:62
rex.bind("ctrl+a>v", "pane.split", { direction = "right" })
-- ~/.config/tmux/tmux.conf:63
rex.bind("ctrl+a>s", "pane.split", { direction = "down" })
-- ~/.config/tmux/tmux.conf:64
rex.bind("ctrl+a>h", "pane.focus", { direction = "left" })
-- ~/.config/tmux/tmux.conf:65
rex.bind("ctrl+a>j", "pane.focus", { direction = "down" })
-- ~/.config/tmux/tmux.conf:66
rex.bind("ctrl+a>k", "pane.focus", { direction = "up" })
-- ~/.config/tmux/tmux.conf:67
rex.bind("ctrl+a>l", "pane.focus", { direction = "right" })
-- ~/.config/tmux/tmux.conf:68
rex.bind("ctrl+a>shift+h", "pane.resize", { amount = 10, direction = "left" })
rex.bind("repeat/shift+h", "pane.resize", { amount = 10, direction = "left" })
-- ~/.config/tmux/tmux.conf:69
rex.bind("ctrl+a>shift+j", "pane.resize", { amount = 10, direction = "down" })
rex.bind("repeat/shift+j", "pane.resize", { amount = 10, direction = "down" })
-- ~/.config/tmux/tmux.conf:70
rex.bind("ctrl+a>shift+k", "pane.resize", { amount = 10, direction = "up" })
rex.bind("repeat/shift+k", "pane.resize", { amount = 10, direction = "up" })
-- ~/.config/tmux/tmux.conf:71
rex.bind("ctrl+a>shift+l", "pane.resize", { amount = 10, direction = "right" })
rex.bind("repeat/shift+l", "pane.resize", { amount = 10, direction = "right" })

-- Ghostty
-- ~/.config/ghostty/config:40
rex.bind("shift+cmd+c", "pane.copy")

-- WezTerm
-- ~/.config/wezterm/wez-keybinds.lua:27
rex.bind("shift+cmd+v", "pane.paste")
-- ~/.config/wezterm/wez-keybinds.lua:32
rex.bind("shift+cmd+r", "client.config.reload")
-- ~/.config/wezterm/wez-keybinds.lua:47
rex.bind("shift+cmd+=", "client.font.reset")
-- ~/.config/wezterm/wez-keybinds.lua:57
rex.bind("shift+cmd+f", "client.find.open")
-- ~/.config/wezterm/wez-keybinds.lua:62
rex.bind("cmd+a>x", "pane.close")
-- ~/.config/wezterm/wez-keybinds.lua:68
rex.bind("cmd+left", "pane.resize", { direction = "left", amount = 2 })
-- ~/.config/wezterm/wez-keybinds.lua:73
rex.bind("cmd+down", "pane.resize", { direction = "down", amount = 2 })
-- ~/.config/wezterm/wez-keybinds.lua:78
rex.bind("cmd+up", "pane.resize", { direction = "up", amount = 2 })
-- ~/.config/wezterm/wez-keybinds.lua:83
rex.bind("cmd+right", "pane.resize", { direction = "right", amount = 2 })
-- ~/.config/wezterm/wez-keybinds.lua:88
rex.bind("cmd+a>shift+k", "pane.resize", { direction = "up", amount = 5 })
-- ~/.config/wezterm/wez-keybinds.lua:89
rex.bind("cmd+a>shift+l", "pane.resize", { direction = "right", amount = 5 })
-- ~/.config/wezterm/wez-keybinds.lua:94
rex.bind("cmd+a>shift+;", "client.palette.toggle")
-- ~/.config/wezterm/wez-keybinds.lua:99
rex.bind("cmd+a>[", "pane.copy_mode.enter")
-- ~/.config/wezterm/wez-keybinds.lua:127
rex.bind("cmd+a>shift+c", "client.tab.new")
-- ~/.config/wezterm/wez-keybinds.lua:132
rex.bind("cmd+a>m", "pane.move_to_new_tab")
-- ~/.config/wezterm/wez-keybinds.lua:146
rex.bind("cmd+a>s", "pane.split.down")
-- ~/.config/wezterm/wez-keybinds.lua:151
rex.bind("cmd+a>v", "pane.split.right")
-- ~/.config/wezterm/wez-keybinds.lua:156
rex.bind("cmd+a>z", "pane.zoom")
-- ~/.config/wezterm/wez-keybinds.lua:166
rex.bind("cmd+a>h", "pane.focus", { direction = "left" })
-- ~/.config/wezterm/wez-keybinds.lua:171
rex.bind("cmd+a>l", "pane.focus", { direction = "right" })
-- ~/.config/wezterm/wez-keybinds.lua:183
rex.bind("shift+cmd+d", "pane.move_to_new_tab")
-- ~/.config/wezterm/wez-keybinds.lua:188
rex.bind("cmd+a>k", "pane.focus", { direction = "up" })
-- ~/.config/wezterm/wez-keybinds.lua:193
rex.bind("cmd+a>j", "pane.focus", { direction = "down" })
-- ~/.config/wezterm/wez-keybinds.lua:230
rex.bind("cmd+a>n", "client.tab.next")
-- ~/.config/wezterm/wez-keybinds.lua:240
rex.bind("cmd+a>p", "client.tab.previous")
-- ~/.config/wezterm/wez-keybinds.lua:245
rex.bind("cmd+a>,", "client.tab.rename")
-- ~/.config/wezterm/wez-keybinds.lua:321
rex.bind("cmd+a>cmd+a", "pane.send_key", { key = "ctrl+a" })
-- ~/.config/wezterm/wez-keybinds.lua:331
rex.bind("alt+3", "pane.send_key", { key = "shift+3" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+`", "pane.send_key", { key = "ctrl+`" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+1", "pane.send_key", { key = "ctrl+1" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+2", "pane.send_key", { key = "ctrl+2" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+3", "pane.send_key", { key = "ctrl+3" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+4", "pane.send_key", { key = "ctrl+4" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+5", "pane.send_key", { key = "ctrl+5" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+6", "pane.send_key", { key = "ctrl+6" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+7", "pane.send_key", { key = "ctrl+7" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+8", "pane.send_key", { key = "ctrl+8" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+9", "pane.send_key", { key = "ctrl+9" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+0", "pane.send_key", { key = "ctrl+0" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+=", "pane.send_key", { key = "ctrl+=" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+w", "pane.send_key", { key = "ctrl+w" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+e", "pane.send_key", { key = "ctrl+e" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+r", "pane.send_key", { key = "ctrl+r" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+t", "pane.send_key", { key = "ctrl+t" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+y", "pane.send_key", { key = "ctrl+y" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+u", "pane.send_key", { key = "ctrl+u" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+i", "pane.send_key", { key = "ctrl+i" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+o", "pane.send_key", { key = "ctrl+o" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+p", "pane.send_key", { key = "ctrl+p" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+[", "pane.send_key", { key = "ctrl+[" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+]", "pane.send_key", { key = "ctrl+]" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+\\", "pane.send_key", { key = "ctrl+\\" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+s", "pane.send_key", { key = "ctrl+s" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+d", "pane.send_key", { key = "ctrl+d" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+f", "pane.send_key", { key = "ctrl+f" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+g", "pane.send_key", { key = "ctrl+g" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+j", "pane.send_key", { key = "ctrl+j" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+l", "pane.send_key", { key = "ctrl+l" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+v", "pane.send_key", { key = "ctrl+v" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+;", "pane.send_key", { key = "ctrl+;" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+'", "pane.send_key", { key = "ctrl+'" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+z", "pane.send_key", { key = "ctrl+z" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+x", "pane.send_key", { key = "ctrl+x" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+c", "pane.send_key", { key = "ctrl+c" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+b", "pane.send_key", { key = "ctrl+b" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+n", "pane.send_key", { key = "ctrl+n" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+.", "pane.send_key", { key = "ctrl+." })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("cmd+/", "pane.send_key", { key = "ctrl+/" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("shift+cmd+6", "pane.send_key", { key = "ctrl+shift+6" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("shift+cmd+8", "pane.send_key", { key = "ctrl+shift+8" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("shift+cmd+\\", "pane.send_key", { key = "ctrl+shift+\\" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("shift+cmd+/", "pane.send_key", { key = "ctrl+shift+/" })
-- ~/.config/wezterm/wez-keybinds.lua:335
rex.bind("shift+cmd+1", "pane.send_key", { key = "ctrl+shift+1" })
-- ~/.config/wezterm/wez-keybinds.lua:345
rex.bind("cmd+a>1", "client.tab.goto", { index = 1 })
-- ~/.config/wezterm/wez-keybinds.lua:345
rex.bind("cmd+a>2", "client.tab.goto", { index = 2 })
-- ~/.config/wezterm/wez-keybinds.lua:345
rex.bind("cmd+a>3", "client.tab.goto", { index = 3 })
-- ~/.config/wezterm/wez-keybinds.lua:345
rex.bind("cmd+a>4", "client.tab.goto", { index = 4 })
-- ~/.config/wezterm/wez-keybinds.lua:345
rex.bind("cmd+a>5", "client.tab.goto", { index = 5 })
-- ~/.config/wezterm/wez-keybinds.lua:345
rex.bind("cmd+a>6", "client.tab.goto", { index = 6 })
-- ~/.config/wezterm/wez-keybinds.lua:345
rex.bind("cmd+a>7", "client.tab.goto", { index = 7 })
-- ~/.config/wezterm/wez-keybinds.lua:345
rex.bind("cmd+a>8", "client.tab.goto", { index = 8 })

-- WezTerm workspace/session navigation: Cmd+A, then ( or ).
rex.bind("cmd+a>shift+9", "session.previous")
rex.bind("cmd+a>shift+0", "session.next")
rex.bind("cmd+a>shift+4", "session.rename")

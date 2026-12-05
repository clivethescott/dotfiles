-- Client
rex.bind("ctrl+a>r", "client.config.reload")
rex.bind("shift+cmd+r", "client.config.reload")
rex.bind("shift+cmd+=", "client.font.reset")
rex.bind("shift+cmd+f", "client.find.open")
rex.bind("cmd+a>shift+;", "client.palette.toggle")

-- Sessions
-- Cmd+K uses Rex's built-in session picker.
rex.bind("ctrl+a>0", "session.switch")
rex.bind("ctrl+a>shift+s", "session.switch")
rex.bind("cmd+a>shift+9", "session.previous")
rex.bind("cmd+a>shift+0", "session.next")
rex.bind("cmd+a>shift+4", "session.rename")

-- Tabs
rex.bind("alt+p", "client.tab.previous")
rex.bind("alt+n", "client.tab.next")
rex.bind("cmd+a>p", "client.tab.previous")
rex.bind("cmd+a>n", "client.tab.next")
rex.bind("ctrl+a>c", "client.tab.new")
rex.bind("ctrl+a>shift+c", "client.tab.new")
rex.bind("ctrl+a>g", "client.tab.new")
rex.bind("cmd+a>shift+c", "client.tab.new")
rex.bind("ctrl+a>,", "client.tab.rename")
rex.bind("cmd+a>,", "client.tab.rename")

for index = 1, 8 do
  rex.bind("cmd+a>" .. index, "client.tab.goto", { index = index })
end

-- Panes
rex.bind("ctrl+a>q", "pane.close")
rex.bind("cmd+a>x", "pane.close")
rex.bind("ctrl+a>v", "pane.split", { direction = "right" })
rex.bind("ctrl+a>s", "pane.split", { direction = "down" })
rex.bind("cmd+a>v", "pane.split.right")
rex.bind("cmd+a>s", "pane.split.down")
rex.bind("cmd+a>z", "pane.zoom")
rex.bind("cmd+a>m", "pane.move_to_new_tab")
rex.bind("shift+cmd+d", "pane.move_to_new_tab")

-- Pane movement and resizing
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+a>ctrl+r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")

local directions = { h = "left", j = "down", k = "up", l = "right" }
for key, direction in pairs(directions) do
  rex.bind("ctrl+a>" .. key, "pane.focus", { direction = direction })
  rex.bind("cmd+a>" .. key, "pane.focus", { direction = direction })
  rex.bind("ctrl+a>shift+" .. key, "pane.resize", { direction = direction, amount = 10 })
  rex.bind("repeat/shift+" .. key, "pane.resize", { direction = direction, amount = 10 })
  rex.bind("cmd+" .. direction, "pane.resize", { direction = direction, amount = 2 })
end

rex.bind("cmd+a>shift+k", "pane.resize", { direction = "up", amount = 5 })
rex.bind("cmd+a>shift+l", "pane.resize", { direction = "right", amount = 5 })

-- Clipboard and copy mode
rex.bind("shift+cmd+c", "pane.copy")
rex.bind("shift+cmd+v", "pane.paste")
rex.bind("cmd+a>[", "pane.copy_mode.enter")

-- Terminal key forwarding
-- Send Ctrl+A through the prefix so Vim can increment numbers.
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })
rex.bind("cmd+a>cmd+a", "pane.send_key", { key = "ctrl+a" })
rex.bind("ctrl+l", "pane.send_key", { key = "ctrl+l" })
rex.bind("alt+3", "pane.send_key", { key = "shift+3" })

for digit = 0, 9 do
  rex.bind("cmd+" .. digit, "pane.send_key", { key = "ctrl+" .. digit })
end

local forwarded_keys = {
  "b", "c", "d", "e", "f", "g", "i", "j", "l", "n", "o", "p",
  "r", "s", "t", "u", "v", "w", "x", "y", "z",
  "`", "=", "[", "]", "\\", ";", "'", ".",
}
for _, key in ipairs(forwarded_keys) do
  rex.bind("cmd+" .. key, "pane.send_key", { key = "ctrl+" .. key })
end

for _, key in ipairs({ "1", "6", "8", "\\", "/" }) do
  rex.bind("shift+cmd+" .. key, "pane.send_key", { key = "ctrl+shift+" .. key })
end

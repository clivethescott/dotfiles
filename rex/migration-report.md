# Rex keybinding migration

Rex loads `~/.config/rex/init.lua` via the symlink to this directory.

zellij, kitty, Alacritty and iTerm2 were excluded by your later instructions. WezTerm defaults are disabled; generated bindings were expanded and later entries win. No layouts directory was read. The secondary Ghostty config contains only comments. The onboarding session was not renamed.

WezTerm is the primary source. tmux and Ghostty contribute non-conflicting shortcuts. `cmd+k` remains the session picker by choice.

## Follow-up audit — 2026-11-27

The live Rex keymap contains the following corrections. Rex deliberately uses previous tab for `cmd+a>p`; the WezTerm source maps both P and N to next tab.

| Shortcut in Rex | Loaded action |
| --- | --- |
| ⌘A, then P | Previous tab (`client.tab.previous`) |
| ⌘A, then N | Next tab (`client.tab.next`) |
| ⌘A, then `(` (⇧9) | Previous session (`session.previous`) |
| ⌘A, then `)` (⇧0) | Next session (`session.next`) |
| ⌘A, then `$` (⇧4) | Rename session (`session.rename`) |

### Restored shortcuts

The audit identified these six missing bindings. They are now in `init.lua` and use actions available in Rex for Mac Preview 35.

| Source shortcut | Rex action | Notes |
| --- | --- | --- |
| ⌘⇧V | `pane.paste` | Clipboard paste in both WezTerm and Ghostty. |
| ⌘A, then `[` | `pane.copy_mode.enter` | ⌘⇧C, Rex’s default entry shortcut, is assigned to Ghostty’s copy action. Once in copy mode, Rex already uses V to select and Y to yank, covering those tmux bindings. |
| ⌘A, then Z | `pane.zoom` | WezTerm’s callback checks for more than one pane first. Rex also has a documented ⌘⇧Return default for zoom. |
| ⌘A, then M / ⌘⇧D | `pane.move_to_new_tab` | Both shortcuts move the focused pane to a new tab. To split down, use ⌘A, then S. |
| ⌘A, then `,` | `client.tab.rename` | Rex already uses this action for the tmux Ctrl+A sequence. |

### Partial matches and custom actions

| Source shortcut | Finding |
| --- | --- |
| ⌘A, then T | `pane.go_to` is Rex’s closest match to the WezTerm launcher. It can also show panes, while the source launcher requests workspaces and tabs. |
| ⌘A, then ⇧S | `session.new` creates a session. The WezTerm prompt to name a workspace and switch to it needs a custom action for parity. |
| ⌘A, then F / `{` / R | The source uses pane selection, Quick Select for text, and clockwise pane rotation, respectively. The client has a general picker and directional movement, but no direct equivalents for these three behaviors. The earlier swap-picker binding on R is superseded by rotation in WezTerm. |
| ⌘A, then ⇧M / U | The source moves one pane to a new OS window and maximizes the current OS window, respectively. Rex can move a pane to a new tab and a tab to a new window as separate actions. Its full-screen toggle differs from maximize. |
| ⌘A, then Tab / Ctrl+A, then Tab | These return to the last active tab. Rex offers previous-in-order and pane navigation history, which can cross tabs and sessions. Neither is an exact replacement. |
| ⌘A, then C / G | The source prompts for a named tab or launches `lazygit`, respectively. Rex’s Lua prompt and tab creation APIs can implement both. The tmux Ctrl+A, then G mapping currently opens a plain tab. |
| ⇧Return | WezTerm explicitly sends Escape then carriage return for Claude. The live terminal-write API accepts these bytes, so a Lua binding can reproduce it. Ordinary Shift+Return input depends on the terminal and application. |
| ⌘⌥1–8 | Built-in tab movement is relative. A Lua action can read tab order and call the installed server’s `session.move_window` with `before_window_id` to move to a numbered position. |
| Ctrl+A, then `/` / ⇧P | Rex has copy-mode search and system clipboard paste. The former requires entering copy mode first, and the latter uses a different buffer from tmux’s paste stack. |
| Ctrl+A, then ⇧S / O / X | These source keys open tmux-fzf, sesh, and the tmux URL picker, respectively. Rex maps the first to `session.switch`. The tmux menus, directory sources, and URL extraction patterns were omitted. |
| ⌥⌘Q / ⌘A, then ⇧Q | The source quits the entire app. No quit-app action appeared in the connected Rex client’s action list. |
| ⌘⇧8 (Ghostty global shortcut) | Rex currently sends Ctrl+Shift+8 to the terminal on this key. The connected client offers `client.visibility.toggle`. Rex documents its separate quick terminal action as Bleeding Edge, and that action is absent from this Preview client. |

The source’s second tmux prefix (Option+A), mouse bindings, and plugin behavior are outside keyboard parity in this config. Rex can copy on selection as a setting, which differs from tmux’s copy-and-exit on mouse release. The source’s ⌘+ font increase still collides with the existing ⌘⇧= reset; ⌘= sends Ctrl+=.

Pane resizing was migrated with the same numeric amounts, but Rex interprets them as a percentage of the split. WezTerm measures the amounts in terminal cells. The tmux keys marked repeatable use a manually entered resize mode in Rex (Ctrl+A, then Ctrl+R), which stays active until Enter or Escape. [WezTerm resize reference](https://wezterm.org/config/lua/keyassignment/AdjustPaneSize.html)

Compared the active WezTerm, tmux, and Ghostty configs with the 108 bindings in the loaded server keymap at generation 6. The config hash matched the file on disk. The server returned no diagnostics when given the connected Mac client’s action schemas, and there were no duplicate custom key sequences within a mode. This validates the config layer; app-specific shortcut overrides and physical key presses were not tested. See the [Rex Mac action reference](https://www.superlogical.com/rex/docs/reference/mac-actions) and [Lua API](https://www.superlogical.com/rex/docs/reference/lua).

## Migrated

- ~/.config/tmux/tmux.conf:40 ``bind-key C-a send-keys C-a`` → ctrl+a>ctrl+a → pane.send_key { key = "ctrl+a" }
- ~/.config/tmux/tmux.conf:41 ``bind-key -n C-l send-keys C-l`` → ctrl+l → pane.send_key { key = "ctrl+l" }
- ~/.config/tmux/tmux.conf:42 ``bind-key r source-file ~/.config/tmux/tmux.conf \; display-message "Config reloaded..."`` → ctrl+a>r → client.config.reload
- ~/.config/tmux/tmux.conf:47 ``bind-key 0 choose-session`` → ctrl+a>0 → session.switch
- ~/.config/tmux/tmux.conf:48 ``bind-key S choose-tree`` → ctrl+a>shift+s → session.switch
- ~/.config/tmux/tmux.conf:49 ``bind-key -n M-p previous-window`` → alt+p → client.tab.previous
- ~/.config/tmux/tmux.conf:50 ``bind-key -n M-n next-window`` → alt+n → client.tab.next
- ~/.config/tmux/tmux.conf:52 ``bind-key c new-window -c "#{pane_current_path}" -n "wip"`` → ctrl+a>c → client.tab.new
- ~/.config/tmux/tmux.conf:53 ``bind-key C new-window -a -c "#{pane_current_path}"`` → ctrl+a>shift+c → client.tab.new
- ~/.config/tmux/tmux.conf:54 ``bind-key g new-window -c "#{pane_current_path}" lazygit`` → ctrl+a>g → client.tab.new
- ~/.config/tmux/tmux.conf:56 ``bind-key , command-prompt -p "Rename window:" { rename-window "%%" }`` → ctrl+a>, → client.tab.rename
- ~/.config/tmux/tmux.conf:61 ``bind-key q kill-pane`` → ctrl+a>q → pane.close
- ~/.config/tmux/tmux.conf:62 ``bind-key v split-window -h -c "#{pane_current_path}"`` → ctrl+a>v → pane.split { direction = "right" }
- ~/.config/tmux/tmux.conf:63 ``bind-key s split-window -v -c "#{pane_current_path}"`` → ctrl+a>s → pane.split { direction = "down" }
- ~/.config/tmux/tmux.conf:64 ``bind-key h select-pane -L`` → ctrl+a>h → pane.focus { direction = "left" }
- ~/.config/tmux/tmux.conf:65 ``bind-key j select-pane -D`` → ctrl+a>j → pane.focus { direction = "down" }
- ~/.config/tmux/tmux.conf:66 ``bind-key k select-pane -U`` → ctrl+a>k → pane.focus { direction = "up" }
- ~/.config/tmux/tmux.conf:67 ``bind-key l select-pane -R`` → ctrl+a>l → pane.focus { direction = "right" }
- ~/.config/tmux/tmux.conf:68 ``bind-key -r H resize-pane -L 10`` → ctrl+a>shift+h → pane.resize { amount = 10, direction = "left" }
- ~/.config/tmux/tmux.conf:69 ``bind-key -r J resize-pane -D 10`` → ctrl+a>shift+j → pane.resize { amount = 10, direction = "down" }
- ~/.config/tmux/tmux.conf:70 ``bind-key -r K resize-pane -U 10`` → ctrl+a>shift+k → pane.resize { amount = 10, direction = "up" }
- ~/.config/tmux/tmux.conf:71 ``bind-key -r L resize-pane -R 10`` → ctrl+a>shift+l → pane.resize { amount = 10, direction = "right" }
- ~/.config/ghostty/config:40 ``keybind = cmd+shift+c=copy_to_clipboard`` → shift+cmd+c → pane.copy
- ~/.config/wezterm/wez-keybinds.lua:32 ``    { ⏎       key = 'r', ⏎       mods = 'CMD|SHIFT', ⏎       action = wezterm.action.ReloadConfiguration, ⏎     },`` → shift+cmd+r → client.config.reload
- ~/.config/wezterm/wez-keybinds.lua:37 ``    { ⏎       key = '-', ⏎       mods = 'CMD', ⏎       action = action.DecreaseFontSize ⏎     },`` → cmd+- → client.font.decrease (Rex default)
- ~/.config/wezterm/wez-keybinds.lua:47 ``    { ⏎       key = '=', ⏎       mods = 'CMD|SHIFT', ⏎       action = action.ResetFontSize ⏎     },`` → shift+cmd+= → client.font.reset
- ~/.config/wezterm/wez-keybinds.lua:57 ``    { ⏎       key = 'f', ⏎       mods = 'CMD|SHIFT', ⏎       action = action.Search({ CaseInSensitiveString = '' }) ⏎     },`` → shift+cmd+f → client.find.open
- ~/.config/wezterm/wez-keybinds.lua:62 ``    { ⏎       key = 'x', ⏎       mods = 'LEADER', ⏎       action = wezterm.action.CloseCurrentPane { confirm = true }, ⏎     },`` → cmd+a>x → pane.close
- ~/.config/wezterm/wez-keybinds.lua:68 ``    { ⏎       key = 'LeftArrow', ⏎       mods = 'CMD', ⏎       action = wezterm.action.AdjustPaneSize { 'Left', 2 }, ⏎     },`` → cmd+left → pane.resize { direction = "left", amount = 2 }
- ~/.config/wezterm/wez-keybinds.lua:73 ``    { ⏎       key = 'DownArrow', ⏎       mods = 'CMD', ⏎       action = wezterm.action.AdjustPaneSize { 'Down', 2 }, ⏎     },`` → cmd+down → pane.resize { direction = "down", amount = 2 }
- ~/.config/wezterm/wez-keybinds.lua:78 ``    { ⏎       key = 'UpArrow', ⏎       mods = 'CMD', ⏎       action = wezterm.action.AdjustPaneSize { 'Up', 2 }, ⏎     },`` → cmd+up → pane.resize { direction = "up", amount = 2 }
- ~/.config/wezterm/wez-keybinds.lua:83 ``    { ⏎       key = 'RightArrow', ⏎       mods = 'CMD', ⏎       action = wezterm.action.AdjustPaneSize { 'Right', 2 }, ⏎     },`` → cmd+right → pane.resize { direction = "right", amount = 2 }
- ~/.config/wezterm/wez-keybinds.lua:88 ``    { key = 'K', mods = 'LEADER', action = wezterm.action.AdjustPaneSize { 'Up', 5 } },`` → cmd+a>shift+k → pane.resize { direction = "up", amount = 5 }
- ~/.config/wezterm/wez-keybinds.lua:89 ``    { ⏎       key = 'L', ⏎       mods = 'LEADER', ⏎       action = wezterm.action.AdjustPaneSize { 'Right', 5 }, ⏎     },`` → cmd+a>shift+l → pane.resize { direction = "right", amount = 5 }
- ~/.config/wezterm/wez-keybinds.lua:94 ``    { ⏎       key = ':', ⏎       mods = 'LEADER', ⏎       action = wezterm.action.ActivateCommandPalette, ⏎     },`` → cmd+a>shift+; → client.palette.toggle
- ~/.config/wezterm/wez-keybinds.lua:127 ``    { ⏎       key = 'C', ⏎       mods = 'LEADER', ⏎       action = wezterm.action.SpawnTab 'CurrentPaneDomain', ⏎     },`` → cmd+a>shift+c → client.tab.new
- ~/.config/wezterm/wez-keybinds.lua:146 ``    { ⏎       mods   = 'LEADER', ⏎       key    = 's', ⏎       action = action.SplitVertical { domain = 'CurrentPaneDomain' } ⏎     },`` → cmd+a>s → pane.split.down
- ~/.config/wezterm/wez-keybinds.lua:151 ``    { ⏎       mods   = 'LEADER', ⏎       key    = 'v', ⏎       action = action.SplitHorizontal { domain = 'CurrentPaneDomain' } ⏎     },`` → cmd+a>v → pane.split.right
- ~/.config/wezterm/wez-keybinds.lua:166 ``    { ⏎       mods = 'LEADER', ⏎       key = 'h', ⏎       action = action.ActivatePaneDirection 'Left', ⏎     },`` → cmd+a>h → pane.focus { direction = "left" }
- ~/.config/wezterm/wez-keybinds.lua:171 ``    { ⏎       mods = 'LEADER', ⏎       key = 'l', ⏎       action = action.ActivatePaneDirection 'Right', ⏎     },`` → cmd+a>l → pane.focus { direction = "right" }
- ~/.config/wezterm/wez-keybinds.lua:188 ``    { ⏎       mods = 'LEADER', ⏎       key = 'k', ⏎       action = action.ActivatePaneDirection 'Up', ⏎     },`` → cmd+a>k → pane.focus { direction = "up" }
- ~/.config/wezterm/wez-keybinds.lua:193 ``    { ⏎       mods = 'LEADER', ⏎       key = 'j', ⏎       action = action.ActivatePaneDirection 'Down', ⏎     },`` → cmd+a>j → pane.focus { direction = "down" }
- ~/.config/wezterm/wez-keybinds.lua:230 ``    { ⏎       mods = 'LEADER', ⏎       key = 'n', ⏎       action = wezterm.action.ActivateTabRelative(1), ⏎     },`` → cmd+a>n → client.tab.next
- ~/.config/wezterm/wez-keybinds.lua:240 ``    { ⏎       mods = 'LEADER', ⏎       key = 'p', ⏎       action = wezterm.action.ActivateTabRelative(1), ⏎     },`` → cmd+a>p → client.tab.previous (corrected in Rex)
- ~/.config/wezterm/wez-keybinds.lua:284 workspace rename → cmd+a>shift+4 → session.rename
- ~/.config/wezterm/wez-keybinds.lua:319 ``SwitchWorkspaceRelative(1)`` → cmd+a>shift+0 → session.next
- ~/.config/wezterm/wez-keybinds.lua:320 ``SwitchWorkspaceRelative(-1)`` → cmd+a>shift+9 → session.previous
- ~/.config/wezterm/wez-keybinds.lua:321 ``    { -- Send 'CTRL-A' to the terminal when pressing CTRL-A, CTRL-A ⏎       key = 'a', ⏎       mods = 'LEADER|CMD', ⏎       action = wezterm.action.SendKey { key = 'a', mods = 'CTRL' }, ⏎     },`` → cmd+a>cmd+a → pane.send_key { key = "ctrl+a" }
- ~/.config/wezterm/wez-keybinds.lua:331 ``    { key = '3', mods = 'ALT', action = wezterm.action.SendString '#' },`` → alt+3 → pane.send_key { key = "shift+3" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='`']`` → cmd+` → pane.send_key { key = "ctrl+`" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='1']`` → cmd+1 → pane.send_key { key = "ctrl+1" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='2']`` → cmd+2 → pane.send_key { key = "ctrl+2" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='3']`` → cmd+3 → pane.send_key { key = "ctrl+3" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='4']`` → cmd+4 → pane.send_key { key = "ctrl+4" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='5']`` → cmd+5 → pane.send_key { key = "ctrl+5" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='6']`` → cmd+6 → pane.send_key { key = "ctrl+6" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='7']`` → cmd+7 → pane.send_key { key = "ctrl+7" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='8']`` → cmd+8 → pane.send_key { key = "ctrl+8" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='9']`` → cmd+9 → pane.send_key { key = "ctrl+9" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='0']`` → cmd+0 → pane.send_key { key = "ctrl+0" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='=']`` → cmd+= → pane.send_key { key = "ctrl+=" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='w']`` → cmd+w → pane.send_key { key = "ctrl+w" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='e']`` → cmd+e → pane.send_key { key = "ctrl+e" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='r']`` → cmd+r → pane.send_key { key = "ctrl+r" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='t']`` → cmd+t → pane.send_key { key = "ctrl+t" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='y']`` → cmd+y → pane.send_key { key = "ctrl+y" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='u']`` → cmd+u → pane.send_key { key = "ctrl+u" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='i']`` → cmd+i → pane.send_key { key = "ctrl+i" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='o']`` → cmd+o → pane.send_key { key = "ctrl+o" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='p']`` → cmd+p → pane.send_key { key = "ctrl+p" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='[']`` → cmd+[ → pane.send_key { key = "ctrl+[" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char=']']`` → cmd+] → pane.send_key { key = "ctrl+]" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='\\']`` → cmd+\ → pane.send_key { key = "ctrl+\\" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='s']`` → cmd+s → pane.send_key { key = "ctrl+s" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='d']`` → cmd+d → pane.send_key { key = "ctrl+d" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='f']`` → cmd+f → pane.send_key { key = "ctrl+f" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='g']`` → cmd+g → pane.send_key { key = "ctrl+g" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='j']`` → cmd+j → pane.send_key { key = "ctrl+j" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='l']`` → cmd+l → pane.send_key { key = "ctrl+l" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='v']`` → cmd+v → pane.send_key { key = "ctrl+v" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char=';']`` → cmd+; → pane.send_key { key = "ctrl+;" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char="'"]`` → cmd+' → pane.send_key { key = "ctrl+'" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='z']`` → cmd+z → pane.send_key { key = "ctrl+z" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='x']`` → cmd+x → pane.send_key { key = "ctrl+x" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='c']`` → cmd+c → pane.send_key { key = "ctrl+c" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='b']`` → cmd+b → pane.send_key { key = "ctrl+b" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='n']`` → cmd+n → pane.send_key { key = "ctrl+n" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='.']`` → cmd+. → pane.send_key { key = "ctrl+." }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='/']`` → cmd+/ → pane.send_key { key = "ctrl+/" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='^']`` → shift+cmd+6 → pane.send_key { key = "ctrl+shift+6" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='*']`` → shift+cmd+8 → pane.send_key { key = "ctrl+shift+8" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='|']`` → shift+cmd+\ → pane.send_key { key = "ctrl+shift+\\" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='?']`` → shift+cmd+/ → pane.send_key { key = "ctrl+shift+/" }
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='!']`` → shift+cmd+1 → pane.send_key { key = "ctrl+shift+1" }
- ~/.config/wezterm/wez-keybinds.lua:345 ``table.insert(result, { key = tostring(pane), mods = 'LEADER', action = wezterm.action.ActivateTab(pane - 1) }) [pane=1]`` → cmd+a>1 → client.tab.goto { index = 1 }
- ~/.config/wezterm/wez-keybinds.lua:345 ``table.insert(result, { key = tostring(pane), mods = 'LEADER', action = wezterm.action.ActivateTab(pane - 1) }) [pane=2]`` → cmd+a>2 → client.tab.goto { index = 2 }
- ~/.config/wezterm/wez-keybinds.lua:345 ``table.insert(result, { key = tostring(pane), mods = 'LEADER', action = wezterm.action.ActivateTab(pane - 1) }) [pane=3]`` → cmd+a>3 → client.tab.goto { index = 3 }
- ~/.config/wezterm/wez-keybinds.lua:345 ``table.insert(result, { key = tostring(pane), mods = 'LEADER', action = wezterm.action.ActivateTab(pane - 1) }) [pane=4]`` → cmd+a>4 → client.tab.goto { index = 4 }
- ~/.config/wezterm/wez-keybinds.lua:345 ``table.insert(result, { key = tostring(pane), mods = 'LEADER', action = wezterm.action.ActivateTab(pane - 1) }) [pane=5]`` → cmd+a>5 → client.tab.goto { index = 5 }
- ~/.config/wezterm/wez-keybinds.lua:345 ``table.insert(result, { key = tostring(pane), mods = 'LEADER', action = wezterm.action.ActivateTab(pane - 1) }) [pane=6]`` → cmd+a>6 → client.tab.goto { index = 6 }
- ~/.config/wezterm/wez-keybinds.lua:345 ``table.insert(result, { key = tostring(pane), mods = 'LEADER', action = wezterm.action.ActivateTab(pane - 1) }) [pane=7]`` → cmd+a>7 → client.tab.goto { index = 7 }
- ~/.config/wezterm/wez-keybinds.lua:345 ``table.insert(result, { key = tostring(pane), mods = 'LEADER', action = wezterm.action.ActivateTab(pane - 1) }) [pane=8]`` → cmd+a>8 → client.tab.goto { index = 8 }

## Replaced Rex defaults

- shift+cmd+c: copies from the pane (Ghostty). Enter copy mode with `cmd+a>[`.
- shift+cmd+d: moves the pane to a new tab (WezTerm). Split down with `cmd+a>s`.
- shift+cmd+=: no longer increases the font size (Rex default); now resets the font size from ~/.config/wezterm/wez-keybinds.lua:47
- cmd+left: no longer moves to the start of the line in the shell (Rex default); now resizes the pane left by 2 from ~/.config/wezterm/wez-keybinds.lua:68
- cmd+down: no longer jumps to the next shell prompt (Rex default); now resizes the pane down by 2 from ~/.config/wezterm/wez-keybinds.lua:73
- cmd+up: no longer jumps to the previous shell prompt (Rex default); now resizes the pane up by 2 from ~/.config/wezterm/wez-keybinds.lua:78
- cmd+right: no longer moves to the end of the line in the shell (Rex default); now resizes the pane right by 2 from ~/.config/wezterm/wez-keybinds.lua:83
- cmd+1: no longer goes to tab 1 (Rex default); now sends ctrl+1 to the terminal from ~/.config/wezterm/wez-keybinds.lua:335
- cmd+2: no longer goes to tab 2 (Rex default); now sends ctrl+2 to the terminal from ~/.config/wezterm/wez-keybinds.lua:335
- cmd+3: no longer goes to tab 3 (Rex default); now sends ctrl+3 to the terminal from ~/.config/wezterm/wez-keybinds.lua:335
- cmd+4: no longer goes to tab 4 (Rex default); now sends ctrl+4 to the terminal from ~/.config/wezterm/wez-keybinds.lua:335
- cmd+5: no longer goes to tab 5 (Rex default); now sends ctrl+5 to the terminal from ~/.config/wezterm/wez-keybinds.lua:335
- cmd+6: no longer goes to tab 6 (Rex default); now sends ctrl+6 to the terminal from ~/.config/wezterm/wez-keybinds.lua:335
- cmd+7: no longer goes to tab 7 (Rex default); now sends ctrl+7 to the terminal from ~/.config/wezterm/wez-keybinds.lua:335
- cmd+8: no longer goes to tab 8 (Rex default); now sends ctrl+8 to the terminal from ~/.config/wezterm/wez-keybinds.lua:335
- cmd+9: no longer goes to the last tab (Rex default); now sends ctrl+9 to the terminal from ~/.config/wezterm/wez-keybinds.lua:335
- cmd+0: no longer resets the font size (Rex default); now sends ctrl+0 to the terminal from ~/.config/wezterm/wez-keybinds.lua:335
- cmd+=: no longer increases the font size (Rex default); now sends ctrl+= to the terminal from ~/.config/wezterm/wez-keybinds.lua:335
- cmd+w: no longer closes the pane (Rex default); now sends ctrl+w to the terminal from ~/.config/wezterm/wez-keybinds.lua:335
- cmd+r: no longer refreshes the session list (Rex default); now sends ctrl+r to the terminal from ~/.config/wezterm/wez-keybinds.lua:335
- cmd+t: no longer opens a new tab (Rex default); now sends ctrl+t to the terminal from ~/.config/wezterm/wez-keybinds.lua:335
- cmd+y: no longer previews the links on screen in Quick Look (Rex default); now sends ctrl+y to the terminal from ~/.config/wezterm/wez-keybinds.lua:335
- cmd+p: no longer opens the tree of sessions, tabs, and panes (Rex default); now sends ctrl+p to the terminal from ~/.config/wezterm/wez-keybinds.lua:335
- cmd+[: no longer focuses the previous pane (Rex default); now sends ctrl+[ to the terminal from ~/.config/wezterm/wez-keybinds.lua:335
- cmd+]: no longer focuses the next pane (Rex default); now sends ctrl+] to the terminal from ~/.config/wezterm/wez-keybinds.lua:335
- cmd+d: no longer splits the pane to the right (Rex default); now sends ctrl+d to the terminal from ~/.config/wezterm/wez-keybinds.lua:335
- cmd+f: no longer opens find (Rex default); now sends ctrl+f to the terminal from ~/.config/wezterm/wez-keybinds.lua:335
- cmd+g: no longer finds the next match (Rex default); now sends ctrl+g to the terminal from ~/.config/wezterm/wez-keybinds.lua:335
- cmd+n: no longer creates a session (Rex default); now sends ctrl+n to the terminal from ~/.config/wezterm/wez-keybinds.lua:335
- cmd+.: no longer toggles the activity sidebar (Rex default); now sends ctrl+. to the terminal from ~/.config/wezterm/wez-keybinds.lua:335
- cmd+/: no longer toggles the sidebar (Rex default); now sends ctrl+/ to the terminal from ~/.config/wezterm/wez-keybinds.lua:335

## Conflicts between sources

- cmd+.: WezTerm won (~/.config/wezterm/wez-keybinds.lua:335); losing ~/.config/ghostty/config:7 ``keybind = cmd+period=csi:46;5u``
- cmd+\: WezTerm won (~/.config/wezterm/wez-keybinds.lua:335); losing ~/.config/ghostty/config:8 ``keybind = cmd+\=csi:92;5u``
- cmd+b: WezTerm won (~/.config/wezterm/wez-keybinds.lua:335); losing ~/.config/ghostty/config:9 ``keybind = cmd+b=text:\x02``
- cmd+c: WezTerm won (~/.config/wezterm/wez-keybinds.lua:335); losing ~/.config/ghostty/config:10 ``keybind = cmd+c=text:\x03``
- cmd+d: WezTerm won (~/.config/wezterm/wez-keybinds.lua:335); losing ~/.config/ghostty/config:11 ``keybind = cmd+d=text:\x04``
- cmd+e: WezTerm won (~/.config/wezterm/wez-keybinds.lua:335); losing ~/.config/ghostty/config:12 ``keybind = cmd+e=text:\x05``
- cmd+f: WezTerm won (~/.config/wezterm/wez-keybinds.lua:335); losing ~/.config/ghostty/config:13 ``keybind = cmd+f=text:\x06``
- cmd+g: WezTerm won (~/.config/wezterm/wez-keybinds.lua:335); losing ~/.config/ghostty/config:14 ``keybind = cmd+g=text:\x07``
- cmd+h: WezTerm won (~/.config/wezterm/wez-keybinds.lua:335); losing ~/.config/ghostty/config:15 ``keybind = cmd+h=text:\x08``
- cmd+i: WezTerm won (~/.config/wezterm/wez-keybinds.lua:335); losing ~/.config/ghostty/config:16 ``keybind = cmd+i=text:\x09``
- cmd+j: WezTerm won (~/.config/wezterm/wez-keybinds.lua:335); losing ~/.config/ghostty/config:17 ``keybind = cmd+j=text:\x0A``
- cmd+k: WezTerm won (~/.config/wezterm/wez-keybinds.lua:335); losing ~/.config/ghostty/config:18 ``keybind = cmd+k=text:\x0B``
- cmd+l: WezTerm won (~/.config/wezterm/wez-keybinds.lua:335); losing ~/.config/ghostty/config:19 ``keybind = cmd+l=text:\x0C``
- cmd+m: WezTerm won (~/.config/wezterm/wez-keybinds.lua:335); losing ~/.config/ghostty/config:20 ``keybind = cmd+m=text:\x0D``
- cmd+n: WezTerm won (~/.config/wezterm/wez-keybinds.lua:335); losing ~/.config/ghostty/config:21 ``keybind = cmd+n=text:\x0E``
- cmd+o: WezTerm won (~/.config/wezterm/wez-keybinds.lua:335); losing ~/.config/ghostty/config:22 ``keybind = cmd+o=text:\x0F``
- cmd+p: WezTerm won (~/.config/wezterm/wez-keybinds.lua:335); losing ~/.config/ghostty/config:23 ``keybind = cmd+p=text:\x10``
- cmd+q: WezTerm won (~/.config/wezterm/wez-keybinds.lua:335); losing ~/.config/ghostty/config:24 ``keybind = cmd+q=text:\x11``
- cmd+r: WezTerm won (~/.config/wezterm/wez-keybinds.lua:335); losing ~/.config/ghostty/config:25 ``keybind = cmd+r=text:\x12``
- cmd+s: WezTerm won (~/.config/wezterm/wez-keybinds.lua:335); losing ~/.config/ghostty/config:26 ``keybind = cmd+s=text:\x13``
- cmd+t: WezTerm won (~/.config/wezterm/wez-keybinds.lua:335); losing ~/.config/ghostty/config:27 ``keybind = cmd+t=text:\x14``
- cmd+u: WezTerm won (~/.config/wezterm/wez-keybinds.lua:335); losing ~/.config/ghostty/config:28 ``keybind = cmd+u=text:\x15``
- cmd+v: WezTerm won (~/.config/wezterm/wez-keybinds.lua:335); losing ~/.config/ghostty/config:29 ``keybind = cmd+v=text:\x16``
- cmd+w: WezTerm won (~/.config/wezterm/wez-keybinds.lua:335); losing ~/.config/ghostty/config:30 ``keybind = cmd+w=text:\x17``
- cmd+x: WezTerm won (~/.config/wezterm/wez-keybinds.lua:335); losing ~/.config/ghostty/config:31 ``keybind = cmd+x=text:\x18``
- cmd+y: WezTerm won (~/.config/wezterm/wez-keybinds.lua:335); losing ~/.config/ghostty/config:32 ``keybind = cmd+y=text:\x19``
- cmd+z: WezTerm won (~/.config/wezterm/wez-keybinds.lua:335); losing ~/.config/ghostty/config:33 ``keybind = cmd+z=text:\x1A``
- cmd+[: WezTerm won (~/.config/wezterm/wez-keybinds.lua:335); losing ~/.config/ghostty/config:35 ``keybind = cmd+[=text:\x1b``
- cmd+]: WezTerm won (~/.config/wezterm/wez-keybinds.lua:335); losing ~/.config/ghostty/config:36 ``keybind = cmd+]=text:\x1b``
- cmd+6: WezTerm won (~/.config/wezterm/wez-keybinds.lua:335); losing ~/.config/ghostty/config:37 ``keybind = cmd+digit_6=text:\x1E``
- alt+cmd+q: WezTerm won (~/.config/wezterm/wez-keybinds.lua:52); losing ~/.config/ghostty/config:38 ``keybind = cmd+option+q=quit``
- shift+cmd+v: WezTerm and Ghostty both request clipboard paste. The restored shortcut uses `pane.paste`.
- shift+cmd+8: WezTerm won (~/.config/wezterm/wez-keybinds.lua:335); losing ~/.config/ghostty/config:41 ``keybind = global:cmd+shift+8=toggle_quick_terminal``
- shift+cmd+=: WezTerm won (~/.config/wezterm/wez-keybinds.lua:47); losing ~/.config/ghostty/config:42 ``keybind = cmd++=reset_font_size``
- shift+cmd+r: WezTerm won (~/.config/wezterm/wez-keybinds.lua:32); losing ~/.config/ghostty/config:43 ``keybind = cmd+shift+r=reload_config``
- cmd+a: WezTerm won (~/.config/wezterm/wez-keybinds.lua:345); losing ~/.config/ghostty/config:47 ``keybind = cmd+a=text:\x01``

## Original migration omissions

This section preserves the initial migration’s source inventory. The follow-up audit above records current equivalents and supersedes any older claims that an action is unavailable.

- ~/.config/tmux/tmux.conf:4 ``set-option -s escape-time 10`` — the tmux option escape-time has no counterpart in Rex.
- ~/.config/tmux/tmux.conf:5 ``set-option -g focus-events on`` — the tmux option focus-events has no counterpart in Rex.
- ~/.config/tmux/tmux.conf:6 ``set-option -g mouse on`` — the tmux option mouse has no counterpart in Rex.
- ~/.config/tmux/tmux.conf:7 ``set-window-option -g mode-keys vi`` — the tmux option mode-keys has no counterpart in Rex.
- ~/.config/tmux/tmux.conf:9 ``set-option -g prefix2 M-a`` — the tmux option prefix2 has no counterpart in Rex.
- ~/.config/tmux/tmux.conf:10 ``set-option -g history-limit 10000`` — the tmux option history-limit has no counterpart in Rex.
- ~/.config/tmux/tmux.conf:11 ``set-option -g extended-keys on`` — the tmux option extended-keys has no counterpart in Rex.
- ~/.config/tmux/tmux.conf:16 ``set-option -g base-index 1`` — the tmux option base-index has no counterpart in Rex.
- ~/.config/tmux/tmux.conf:17 ``set-window-option -g pane-base-index 1`` — the tmux option pane-base-index has no counterpart in Rex.
- ~/.config/tmux/tmux.conf:18 ``set-option -g renumber-windows on`` — the tmux option renumber-windows has no counterpart in Rex.
- ~/.config/tmux/tmux.conf:19 ``set-option -g allow-passthrough on`` — the tmux option allow-passthrough has no counterpart in Rex.
- ~/.config/tmux/tmux.conf:27 ``set-option -g default-terminal "tmux-256color"`` — the tmux option default-terminal has no counterpart in Rex.
- ~/.config/tmux/tmux.conf:28 ``set-option -s -a terminal-overrides ',xterm-ghostty:RGB'`` — the tmux option -a has no counterpart in Rex.
- ~/.config/tmux/tmux.conf:29 ``set-option -s -a terminal-overrides ',wezterm:RGB'`` — the tmux option -a has no counterpart in Rex.
- ~/.config/tmux/tmux.conf:34 ``if-shell "test -e ~/dotfiles/tmux/theme.tmux.conf" "source-file ~/dotfiles/tmux/theme.tmux.conf"`` — runs a shell command when tmux starts, which Rex has no counterpart for.
- ~/.config/tmux/tmux.conf:51 ``bind-key -r Tab select-window -l`` — switches to the last window, which Rex has no action for.
- ~/.config/tmux/tmux.conf:76 ``bind-key -T copy-mode-vi v send-keys -X begin-selection`` — a copy-mode key table has no counterpart in Rex.
- ~/.config/tmux/tmux.conf:77 ``bind-key -T copy-mode-vi y send-keys -X copy-pipe-and-cancel "pbcopy"`` — a copy-mode key table has no counterpart in Rex.
- ~/.config/tmux/tmux.conf:78 ``bind-key -T copy-mode-vi MouseDragEnd1Pane send-keys -X copy-pipe-and-cancel "pbcopy"`` — a copy-mode key table has no counterpart in Rex.
- ~/.config/tmux/tmux.conf:79 ``bind-key P paste-buffer`` — pastes a tmux buffer, which Rex has no counterpart for.
- ~/.config/tmux/tmux.conf:80 ``bind-key / copy-mode \; send-keys ?`` — enters copy mode, which the supplied table marks as having no counterpart in Rex; also runs send-keys ?, which is not migrated.
- ~/.config/tmux/tmux.conf:86 ``set-option -g @plugin 'sainnhe/tmux-fzf'`` — loads the plugin tmux-fzf, which has no counterpart in Rex.
- ~/.config/tmux/tmux.conf:87 ``set-option -g @plugin 'tmux-plugins/tmux-resurrect'`` — loads the plugin tmux-resurrect, which has no counterpart in Rex.
- ~/.config/tmux/tmux.conf:88 ``set-option -g @plugin 'wfxr/tmux-fzf-url'`` — loads the plugin tmux-fzf-url, which has no counterpart in Rex.
- ~/.config/tmux/tmux.conf:97 ``set-option -g @resurrect-capture-pane-contents 'on'`` — the tmux option @resurrect-capture-pane-contents has no counterpart in Rex.
- ~/.config/tmux/tmux.conf:100 ``set-option -g @fzf-url-bind 'x'`` — the tmux option @fzf-url-bind has no counterpart in Rex.
- ~/.config/tmux/tmux.conf:102 ``set-option -g @fzf-url-custom-pat '(?:^|[\s\x22\x27\x60(=])((?:~|\.{1,2})?/[\w.+@%-]*[\w+@%-](?:/[\w.+@%-]*[\w+@%-])*)'`` — the tmux option @fzf-url-custom-pat has no counterpart in Rex.
- ~/.config/tmux/tmux.conf:103 ``set-option -g @fzf-url-custom-sub '$1'`` — the tmux option @fzf-url-custom-sub has no counterpart in Rex.
- ~/.config/tmux/tmux.conf:104 ``run-shell '/opt/zerobrew/opt/tpm/share/tpm/tpm'`` — loads the plugin manager; plugins have no counterpart in Rex.
- ~/.config/tmux/tmux.conf:110 ``bind-key o run-shell "sesh connect \"$(`` — runs a sesh/fzf-tmux shell pipeline that depends on tmux; not migrated.
- ~/.config/ghostty/config:15 ``keybind = cmd+h=text:\x08`` — macOS uses this key itself.
- ~/.config/ghostty/config:20 ``keybind = cmd+m=text:\x0D`` — macOS uses this key itself.
- ~/.config/ghostty/config:24 ``keybind = cmd+q=text:\x11`` — macOS uses this key itself.
- ~/.config/ghostty/config:34 ``keybind = cmd+left_bracket=text:\x1b`` — replaced by a later binding in the same source.
- ~/.config/ghostty/config:49 ``window-decoration = none`` — The Ghostty setting window-decoration has no counterpart in Rex..
- ~/.config/ghostty/config:83 ``macos-option-as-alt = true`` — The Ghostty setting macos-option-as-alt has no counterpart in Rex..
- ~/.config/ghostty/config:84 ``macos-titlebar-style = transparent`` — The Ghostty setting macos-titlebar-style has no counterpart in Rex..
- ~/.config/ghostty/config:85 ``macos-auto-secure-input = true`` — The Ghostty setting macos-auto-secure-input has no counterpart in Rex..
- ~/.config/ghostty/config:87 ``theme = Nvim Dark`` — The theme is not migrated. Settings > Theme has an Import button that reads a Ghostty or iTerm theme file..
- ~/.config/ghostty/config:90 ``font-family = "JetbrainsMono NFM"`` — The font is not migrated; set it by hand in Settings..
- ~/.config/ghostty/config:91 ``font-style = "Regular"`` — The Ghostty setting font-style has no counterpart in Rex..
- ~/.config/ghostty/config:92 ``font-size = 17`` — The font size is not migrated; set it by hand in Settings..
- ~/.config/ghostty/config:95 ``window-width = 5000`` — The Ghostty setting window-width has no counterpart in Rex..
- ~/.config/ghostty/config:96 ``window-height = 5000`` — The Ghostty setting window-height has no counterpart in Rex..
- ~/.config/ghostty/config:98 ``mouse-hide-while-typing = true`` — The Ghostty setting mouse-hide-while-typing has no counterpart in Rex..
- ~/.config/ghostty/config:100 ``copy-on-select = clipboard`` — The Ghostty setting copy-on-select has no counterpart in Rex..
- ~/.config/ghostty/config:101 ``quit-after-last-window-closed = true`` — The Ghostty setting quit-after-last-window-closed has no counterpart in Rex..
- ~/.config/ghostty/config:102 ``shell-integration = "fish"`` — The Ghostty setting shell-integration has no counterpart in Rex..
- ~/.config/ghostty/config:103 ``shell-integration-features = cursor,no-title`` — The Ghostty setting shell-integration-features has no counterpart in Rex..
- ~/.config/ghostty/config:105 ``auto-update = check`` — The Ghostty setting auto-update has no counterpart in Rex..
- ~/.config/ghostty/config:106 ``cursor-color = #b55a5a`` — The Ghostty setting cursor-color has no counterpart in Rex..
- ~/.config/ghostty/config:107 ``cursor-text = #ffffff`` — The Ghostty setting cursor-text has no counterpart in Rex..
- ~/.config/ghostty/config:110 ``adjust-cursor-thickness = 5`` — The Ghostty setting adjust-cursor-thickness has no counterpart in Rex..
- ~/.config/ghostty/config:111 ``link-url = true`` — The Ghostty setting link-url has no counterpart in Rex..
- ~/.config/ghostty/config:112 ``link-previews = true`` — The Ghostty setting link-previews has no counterpart in Rex..
- ~/.config/ghostty/config:113 ``macos-non-native-fullscreen = true`` — The Ghostty setting macos-non-native-fullscreen has no counterpart in Rex..
- ~/.config/ghostty/config:114 ``split-divider-color = #626262`` — The Ghostty setting split-divider-color has no counterpart in Rex..
- ~/.config/ghostty/config:116 ``scrollback-limit = 100000000`` — The Ghostty setting scrollback-limit has no counterpart in Rex..
- ~/.config/ghostty/config:117 ``quick-terminal-size = 75%,65%`` — The Ghostty setting quick-terminal-size has no counterpart in Rex..
- ~/.config/ghostty/config:118 ``quick-terminal-position = center`` — The Ghostty setting quick-terminal-position has no counterpart in Rex..
- ~/.config/ghostty/config:119 ``clipboard-paste-protection = true`` — The Ghostty setting clipboard-paste-protection has no counterpart in Rex..
- ~/.config/ghostty/config:120 ``window-padding-x = 10, 0`` — The Ghostty setting window-padding-x has no counterpart in Rex..
- ~/.config/ghostty/config:121 ``drag-handle = never`` — The Ghostty setting drag-handle has no counterpart in Rex..
- ~/.config/ghostty/config:122 ``notify-on-command-finish = unfocused`` — The Ghostty setting notify-on-command-finish has no counterpart in Rex..
- ~/.config/ghostty/config:123 ``unfocused-split-opacity = 0.5`` — The Ghostty setting unfocused-split-opacity has no counterpart in Rex..
- ~/.config/wezterm/wez-keybinds.lua:42 ``    { ⏎       key = '+', ⏎       mods = 'CMD', ⏎       action = action.IncreaseFontSize ⏎     },`` — replaced by a later binding in the same source.
- ~/.config/wezterm/wez-keybinds.lua:52 ``    { ⏎       key = 'q', ⏎       mods = 'CMD|OPT', ⏎       action = action.QuitApplication ⏎     },`` — WezTerm QuitApplication has no supplied counterpart or uses a callback beyond a simple spawn.
- ~/.config/wezterm/wez-keybinds.lua:67 ``    { key = 'Q', mods = 'LEADER', action = wezterm.action.QuitApplication },`` — WezTerm QuitApplication has no supplied counterpart or uses a callback beyond a simple spawn.
- ~/.config/wezterm/wez-keybinds.lua:104 ``    { ⏎       key = '{', ⏎       mods = 'LEADER', ⏎       action = action.QuickSelect -- default ⏎     },`` — WezTerm QuickSelect has no supplied counterpart or uses a callback beyond a simple spawn.
- ~/.config/wezterm/wez-keybinds.lua:109 ``    { ⏎       key = 'c', ⏎       mods = 'LEADER', ⏎       -- action = action.SpawnTab 'CurrentPaneDomain', ⏎       action = wezterm.action.PromptInputLine { ⏎         description = 'New tab name:', ⏎         action = wezterm.action_callback(function(window, pane, line) ⏎           -- https://github.com/wezterm/wezterm/issues/4845#issuecomment-1908772170 ⏎           if line then ⏎             local tab, _, _ = window:mux_window():spawn_tab({ ⏎               domain = 'CurrentPaneDomain', ⏎               title = line, ⏎             }) ⏎             tab:set_title(line) ⏎           end ⏎         end), ⏎       }, ⏎     },`` — WezTerm PromptInputLine has no supplied counterpart or uses a callback beyond a simple spawn.
- ~/.config/wezterm/wez-keybinds.lua:139 ``    { ⏎       key = 'M', ⏎       mods = 'LEADER', ⏎       action = wezterm.action_callback(function(_, pane) ⏎         pane:move_to_new_window() ⏎       end), ⏎     },`` — WezTerm action_callback has no supplied counterpart or uses a callback beyond a simple spawn.
- ~/.config/wezterm/wez-keybinds.lua:176 ``    { ⏎       mods = 'LEADER', ⏎       key = 'u', ⏎       action = wezterm.action_callback(function(window, _) ⏎         window:maximize() ⏎       end) ⏎     },`` — WezTerm action_callback has no supplied counterpart or uses a callback beyond a simple spawn.
- ~/.config/wezterm/wez-keybinds.lua:199 ``    { ⏎       mods = 'LEADER', ⏎       key = 'f', ⏎       -- action = wezterm.action.PaneSelect { ⏎       action = wezterm.action.PaneSelect { ⏎         mode = 'Activate', ⏎       }, ⏎     },`` — WezTerm PaneSelect has no supplied counterpart or uses a callback beyond a simple spawn.
- ~/.config/wezterm/wez-keybinds.lua:207 ``    { ⏎       mods = 'LEADER', ⏎       key = 'r', ⏎       action = wezterm.action.PaneSelect { ⏎         mode = 'SwapWithActive', ⏎       }, ⏎     },`` — replaced by a later binding in the same source.
- ~/.config/wezterm/wez-keybinds.lua:214 ``    { ⏎       mods = 'LEADER', ⏎       key = 'r', ⏎       action = wezterm.action.RotatePanes 'Clockwise', ⏎     },`` — WezTerm RotatePanes has no supplied counterpart or uses a callback beyond a simple spawn.
- ~/.config/wezterm/wez-keybinds.lua:219 ``    { ⏎       mods = 'LEADER', ⏎       key = 'g', ⏎       action = wezterm.action.SpawnCommandInNewTab { ⏎         args = { ⏎           os.getenv 'SHELL', -- https://wezterm.org/faq.html#im-on-macos-and-wezterm-cannot-find-things-in-my-path ⏎           '-c', ⏎           'lazygit' ⏎         }, ⏎       } ⏎     },`` — WezTerm SpawnCommandInNewTab has no supplied counterpart or uses a callback beyond a simple spawn.
- ~/.config/wezterm/wez-keybinds.lua:235 ``    { ⏎       mods = 'LEADER', ⏎       key = 'Tab', ⏎       action = wezterm.action.ActivateLastTab, ⏎     },`` — WezTerm ActivateLastTab has no supplied counterpart or uses a callback beyond a simple spawn.
- ~/.config/wezterm/wez-keybinds.lua:260 ``    { -- Prompt for a name to use for a new session/workspace and switch to it. ⏎       key = 'S', ⏎       mods = 'LEADER', ⏎       action = wezterm.action.PromptInputLine { ⏎         description = wezterm.format { ⏎           { Attribute = { Intensity = 'Bold' } }, ⏎           { Foreground = { AnsiColor = 'Fuchsia' } }, ⏎           { Text = 'Enter name for new workspace' }, ⏎         }, ⏎         action = wezterm.action_callback(function(window, pane, line) ⏎           -- line will be `nil` if they hit escape without entering anything ⏎           -- An empty string if they just hit enter ⏎           -- Or the actual line of text they wrote ⏎           if line then ⏎             window:perform_action( ⏎               wezterm.action.SwitchToWorkspace { ⏎                 name = line, ⏎               }, ⏎               pane ⏎             ) ⏎           end ⏎         end), ⏎       }, ⏎     },`` — WezTerm PromptInputLine has no supplied counterpart or uses a callback beyond a simple spawn.
- ~/.config/wezterm/wez-keybinds.lua:301 ``    { key = "Enter", mods = "SHIFT",  action = wezterm.action { SendString = "\x1b\r" } }, -- claude`` — WezTerm SendString has no supplied counterpart or uses a callback beyond a simple spawn.
- ~/.config/wezterm/wez-keybinds.lua:302 ``    {                                                                                      -- Show the launcher in fuzzy selection mode and have it list all workspaces ⏎       key = 't', ⏎       mods = 'LEADER', ⏎       action = wezterm.action.ShowLauncherArgs { ⏎         flags = 'FUZZY|WORKSPACES|TABS', ⏎       }, ⏎     },`` — WezTerm ShowLauncherArgs has no supplied counterpart or uses a callback beyond a simple spawn.
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='q']`` — macOS uses this key itself.
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='h']`` — macOS uses this key itself.
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='k']`` — cmd+k remains the Rex session picker by your decision.
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='m']`` — macOS uses this key itself.
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='$']`` — macOS uses this key itself.
- ~/.config/wezterm/wez-keybinds.lua:335 ``table.insert(result, { key = char, mods = 'CMD', action = action.SendKey { key = char, mods = 'CTRL' } }) [char='#']`` — macOS uses this key itself.
- ~/.config/wezterm/wez-keybinds.lua:350 ``table.insert(result, { key = tostring(pane), mods = 'CMD|ALT', action = wezterm.action.MoveTab(pane - 1) }) [pane=1]`` — moves tab to an absolute index; Rex only moves tabs backward or forward.
- ~/.config/wezterm/wez-keybinds.lua:350 ``table.insert(result, { key = tostring(pane), mods = 'CMD|ALT', action = wezterm.action.MoveTab(pane - 1) }) [pane=2]`` — moves tab to an absolute index; Rex only moves tabs backward or forward.
- ~/.config/wezterm/wez-keybinds.lua:350 ``table.insert(result, { key = tostring(pane), mods = 'CMD|ALT', action = wezterm.action.MoveTab(pane - 1) }) [pane=3]`` — moves tab to an absolute index; Rex only moves tabs backward or forward.
- ~/.config/wezterm/wez-keybinds.lua:350 ``table.insert(result, { key = tostring(pane), mods = 'CMD|ALT', action = wezterm.action.MoveTab(pane - 1) }) [pane=4]`` — moves tab to an absolute index; Rex only moves tabs backward or forward.
- ~/.config/wezterm/wez-keybinds.lua:350 ``table.insert(result, { key = tostring(pane), mods = 'CMD|ALT', action = wezterm.action.MoveTab(pane - 1) }) [pane=5]`` — moves tab to an absolute index; Rex only moves tabs backward or forward.
- ~/.config/wezterm/wez-keybinds.lua:350 ``table.insert(result, { key = tostring(pane), mods = 'CMD|ALT', action = wezterm.action.MoveTab(pane - 1) }) [pane=6]`` — moves tab to an absolute index; Rex only moves tabs backward or forward.
- ~/.config/wezterm/wez-keybinds.lua:350 ``table.insert(result, { key = tostring(pane), mods = 'CMD|ALT', action = wezterm.action.MoveTab(pane - 1) }) [pane=7]`` — moves tab to an absolute index; Rex only moves tabs backward or forward.
- ~/.config/wezterm/wez-keybinds.lua:350 ``table.insert(result, { key = tostring(pane), mods = 'CMD|ALT', action = wezterm.action.MoveTab(pane - 1) }) [pane=8]`` — moves tab to an absolute index; Rex only moves tabs backward or forward.
- ~/.config/wezterm/wez-keybinds.lua:6 ``    { ⏎       event = { Up = { streak = 1, button = 'Left' } }, ⏎       mods = 'CMD', ⏎       action = wezterm.action.OpenLinkAtMouseCursor, ⏎     },`` — mouse bindings have no supplied Rex counterpart.
- ~/.config/wezterm/wez-keybinds.lua:11 ``    { ⏎       event = { Up = { streak = 1, button = 'Left' } }, ⏎       mods = 'CMD|SHIFT', ⏎       action = wezterm.action.OpenLinkAtMouseCursor, ⏎     }`` — mouse bindings have no supplied Rex counterpart.
- ~/.config/wezterm/wezterm.lua:3 ``local utils = require 'wez-utils'`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:8 ``wezterm.on('gui-startup', function(cmd)`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:14 ``wezterm.on('gui-attached', function()`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:24 ``wezterm.on('update-right-status', function(window, pane)`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:34 ``wezterm.on('format-tab-title', function(tab, _)`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:42 ``local color_scheme = utils.patch_color_scheme('catppuccin-mocha')`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:47 ``  term = 'wezterm',`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:48 ``  max_fps = 120,`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:49 ``  front_end = 'WebGpu',`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:50 ``  disable_default_key_bindings = true, -- https://wezfurlong.org/wezterm/config/default-keys.html?h=keys`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:54 ``    XDG_CONFIG_HOME = home_dir .. '/.config',`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:55 ``    XDG_DATA_HOME = home_dir .. '/.local/share',`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:56 ``    XDG_STATE_HOME = home_dir .. '/.local/state',`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:57 ``    XDG_CACHE_HOME = home_dir .. '/.cache',`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:59 ``  hide_tab_bar_if_only_one_tab = false,`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:60 ``  font_size = 17,`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:61 ``  line_height = 1.1,`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:62 ``  scrollback_lines = 10000,`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:63 ``  font = wezterm.font_with_fallback{'JetbrainsMono NFM', 'Hack Nerd Font Mono'},`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:64 ``  use_fancy_tab_bar = false,`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:65 ``  tab_bar_at_bottom = false,`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:66 ``  tab_max_width = 30,`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:71 ``        bg_color = '#14161b',`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:72 ``        fg_color = '#626262',`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:75 ``        bg_color = '#14161b',`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:76 ``        fg_color = '#b3f6c0',`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:78 ``      background = '#14161b',`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:80 ``    cursor_fg = '#ffffff',`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:81 ``    cursor_bg = '#b55a5a',`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:83 ``  color_scheme = 'NvimDark', -- may need nightly for this`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:84 ``  window_decorations = "RESIZE",`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:86 ``    border_left_width = '1px',`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:87 ``    border_right_width = '1px',`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:88 ``    border_bottom_height = '1px',`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:89 ``    border_top_height = '1px',`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:90 ``    border_left_color = '#484848',`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:91 ``    border_right_color = '#484848',`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:92 ``    border_bottom_color = '#484848',`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:93 ``    border_top_color = '#484848',`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:95 ``  quit_when_all_windows_are_closed = false,`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:96 ``  initial_cols = 120,`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:97 ``  initial_rows = 35,`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:98 ``  audible_bell = "Disabled",`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:99 ``  window_close_confirmation = "NeverPrompt",`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:104 ``    top = 15,`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:105 ``    left = 20,`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:106 ``    right = 10,`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:113 ``    saturation = 0.2,`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:114 ``    brightness = 0.2,`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:123 ``  default_gui_startup_args = { 'connect', 'unix' }`` — WezTerm callback, appearance, environment or multiplexing setting is not migrated.
- ~/.config/wezterm/wezterm.lua:101 ``    ['catppuccin-mocha-patched'] = color_scheme,`` — WezTerm color scheme definitions are not migrated.
- ~/.tmux/plugins/tpm — inspected by name only; plugins have no counterpart in Rex.
- ~/.config/tmux/plugins/tmux — inspected by name only; plugins have no counterpart in Rex.
- ~/.config/tmux/plugins/tmux-fzf — inspected by name only; plugins have no counterpart in Rex.
- ~/.config/tmux/plugins/tmux-fzf-url — inspected by name only; plugins have no counterpart in Rex.
- ~/.config/tmux/plugins/tmux-resurrect — inspected by name only; plugins have no counterpart in Rex.

## Verification

`rex config check` passed with 114 bindings and no diagnostics. Rex reloaded the config at generation 7. The live keymap confirmed all six restored shortcuts and the existing `cmd+a>s` split-down binding.

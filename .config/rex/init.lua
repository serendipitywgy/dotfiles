-- Ctrl+W prefix. Keep Rexia's regular shortcuts and Ctrl+H/J/K/L/I.
local prefix = "ctrl+w>"

-- Panes
rex.bind(prefix .. "v", "pane.split.right")
rex.bind(prefix .. "s", "pane.split.down")
rex.bind(prefix .. "z", "pane.zoom")
rex.bind(prefix .. "=", "pane.balance")
rex.bind(prefix .. "x", "pane.close")
rex.bind(prefix .. "f", "pane.float")
rex.bind(prefix .. "shift+f", "pane.new_floating")
rex.bind(prefix .. "shift+b", "pane.move_to_new_tab")
rex.bind(prefix .. "r", "pane.rename")
rex.bind(prefix .. "o", "pane.focus_next")
rex.bind(prefix .. "shift+h", "pane.move.left")
rex.bind(prefix .. "shift+j", "pane.move.down")
rex.bind(prefix .. "shift+k", "pane.move.up")
rex.bind(prefix .. "shift+l", "pane.move.right")

-- Tabs and sessions
rex.bind(prefix .. "c", "client.tab.new")
rex.bind(prefix .. "n", "client.tab.next")
rex.bind(prefix .. "p", "client.tab.previous")
rex.bind(prefix .. ",", "client.tab.rename")
rex.bind(prefix .. "m", "client.tab.mute")
rex.bind(prefix .. "w", "pane.go_to")
rex.bind(prefix .. "shift+s", "session.new")
rex.bind(prefix .. "a", "session.switch")
rex.bind(prefix .. "shift+4", "session.rename")

-- Activity, search and tools
rex.bind(prefix .. "shift+a", "pane.view_activity")
rex.bind(prefix .. "/", "client.find.open")
rex.bind(prefix .. "b", "pane.copy_mode.enter")
rex.bind(prefix .. "i", "pane.insert_path")
rex.bind(prefix .. "g", "pane.go_to_directory")
rex.bind(prefix .. "h", "client.sidebar.toggle")
rex.bind(prefix .. "shift+;", "client.palette.toggle")
rex.bind(prefix .. "shift+/", "client.shortcuts.edit")

-- Send a literal Ctrl+W, or cancel without sending Esc to the application.
rex.bind(prefix .. "ctrl+w", "pane.send_key", { key = "ctrl+w" })
rex.bind(prefix .. "esc", "client.mode.exit")

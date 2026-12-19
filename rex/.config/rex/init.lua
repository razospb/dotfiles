local leader = "ctrl+a>"

-- Press leader twice to send Ctrl+b to the terminal
rex.bind(leader .. "ctrl+a", "pane.send_key", { key = "ctrl+a" })

-- Rename tab (tmux window: prefix + ,)
rex.bind(leader .. ",", "client.tab.rename")

-- Rename session (tmux session: prefix + $)
rex.bind(leader .. "shift+4", "session.rename")

-- Switch to next and previous window (tab)
rex.bind(leader .. "n", "client.tab.next")
rex.bind(leader .. "p", "client.tab.previous")

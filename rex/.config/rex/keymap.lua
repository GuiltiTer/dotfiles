local leader = "cmd+b>"

rex.bind(leader .. "t", "client.tab.new")
rex.bind(leader .. "s", "client.sidebar.toggle")
rex.bind(leader .. "p", "client.palette.toggle")

rex.bind(leader .. "h", "pane.focus.left")
rex.bind(leader .. "j", "pane.focus.down")
rex.bind(leader .. "k", "pane.focus.up")
rex.bind(leader .. "l", "pane.focus.right")

rex.bind(leader .. "f>s", "session.switch")

-- Local Rexia trial: mirror the navigation keys in ~/.tmux.conf.
-- Rexia 0.1.1: do not depend on client_actions (queued pane.send_key).
-- Returning false from client.key delivers the original key directly to the PTY.
-- In Neovim rex-navigator.nvim then handles local windows and edge handoff.
local function navigator(key, direction)
  rex.bind("ctrl+" .. key, function(ctx)
    local proc = rex.block.call("com.superlogical.terminal", "process", { block_id = ctx.block_id })
    local name = proc and proc.foreground and proc.foreground.name
    if type(name) ~= "string" or name == "" then return false end
    name = name:lower()
    if name:find("vim", 1, true) or name:match("view$") or name == "vi" or name:find("fzf", 1, true) or name:match("^tmux") then
      return false
    end
    return rex.call("session.focus_direction", { session_id = ctx.session_id, direction = direction, wrap = false }) ~= nil
  end)
end
for key, direction in pairs({ h = "left", j = "down", k = "up", l = "right" }) do navigator(key, direction) end
local function prefix(key, action, args)
  if args then rex.bind("ctrl+w>" .. key, action, args)
  else rex.bind("ctrl+w>" .. key, action) end
end

prefix("ctrl+w", "pane.send_key", { key = "ctrl+w" })
prefix("c", "client.tab.new")
prefix("n", "client.tab.next")
prefix("p", "client.tab.previous")
for i = 1, 9 do prefix(tostring(i), "client.tab.goto", { index = i }) end
prefix("s", "session.switch")
prefix("t", "client.sidebar.toggle")
prefix("w", "pane.go_to") -- Rexia's searchable picker, not tmux's window tree

prefix("shift+5", "pane.split.right") -- %
prefix("shift+'", "pane.split.down")  -- "
prefix("i", "pane.split.auto")
prefix("o", "pane.focus_next")
prefix("z", "pane.zoom")
prefix("shift+b", "pane.move_to_new_tab")
prefix("[", "pane.copy_mode.enter")
prefix("r", "client.config.reload")
for _, direction in ipairs({ "left", "right", "up", "down" }) do
  prefix(direction, "pane.focus." .. direction)
  rex.bind("shift+" .. direction, "pane.resize", { direction = direction, amount = 5 })
end
rex.bind("alt+shift+left", "client.tab.move.backward")
rex.bind("alt+shift+right", "client.tab.move.forward")

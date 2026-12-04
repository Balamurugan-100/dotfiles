-- Rex init.lua — modeled on your tmux.conf
--
-- tmux uses a prefix key (<C-s>) before every command. To mimic that here,
-- we bind <C-s> to enter a "prefix" mode that auto-exits after one shortcut,
-- so the flow is:  C-s  then  <command key>   (exactly like tmux).
--
-- Press C-s, then one of:
--   |       split pane right        (tmux prefix |)   →  press shift+\ after C-s
--   -       split pane down         (tmux prefix -)
--   c       new tab/window          (tmux prefix c)
--   a       new session             (tmux prefix : new-session)
--   h/j/k/l focus pane left/down/up/right   (tmux prefix h/j/k/l; j=down, k=up)
--   p       previous tab            (tmux prefix p / C-p)
--   n       next tab                (tmux prefix n / C-n)
--   1-9     goto tab N              (tmux prefix M-1..M-9)
--   r       rename tab/window       (tmux prefix r)
--   s       switch session          (like your sesh / prefix-t binding)
--   d       close session           (tmux prefix d = detach-client)
--   x       close pane              (tmux prefix x)
--   z       zoom pane               (tmux prefix z)
--   [       enter copy mode         (tmux prefix [)
--   q       exit all modes (panic)
--
-- NOTE: Rex matches keys case-insensitively (on the unshifted key), so
-- s and S are the same key. Use distinct letters, not capitals, to avoid
-- collisions.
--
-- After changing this file, run:  rex config reload
-- Validate:   rex config check
--
-- NOTE: C-s is consumed as the prefix and won't be sent to the shell
-- (e.g. forward-search). That mirrors your tmux setup.

-- ---------------------------------------------------------------------------
-- Prefix key: Ctrl+S  (your tmux prefix)
-- `once = true` leaves the mode automatically after one shortcut.
-- ---------------------------------------------------------------------------
rex.bind("ctrl+s", "client.mode.enter", { name = "prefix", once = true })

-- ---------------------------------------------------------------------------
-- Pane splitting  (tmux: prefix |  /  prefix -)
-- ---------------------------------------------------------------------------
rex.bind("prefix/shift+\\", "pane.split", { direction = "right" })   -- prefix |  (shift+\)
rex.bind("prefix/-", "pane.split", { direction = "down" })           -- prefix -

-- ---------------------------------------------------------------------------
-- New tab / new session
--   c  → new tab/window        (tmux prefix c  = new-window)
--   a  → new session           (tmux prefix : new-session)
-- ---------------------------------------------------------------------------
rex.bind("prefix/c", "client.tab.new")
rex.bind("prefix/a", "session.new")

-- ---------------------------------------------------------------------------
-- Pane navigation  (tmux: prefix h/j/k/l ; j=down, k=up)
-- ---------------------------------------------------------------------------
rex.bind("prefix/h", "pane.focus.left")
rex.bind("prefix/j", "pane.focus.down")
rex.bind("prefix/k", "pane.focus.up")
rex.bind("prefix/l", "pane.focus.right")

-- ---------------------------------------------------------------------------
-- Tab/window navigation  (tmux: prefix p previous, prefix n next,
--                          prefix M-1..M-9 goto window N)
-- ---------------------------------------------------------------------------
rex.bind("prefix/p", "client.tab.previous")
rex.bind("prefix/n", "client.tab.next")
for i = 1, 9 do
  rex.bind("prefix/" .. i, "client.tab.goto", { index = i })
end

-- ---------------------------------------------------------------------------
-- Sessions / panes
--   r  rename tab/window    (tmux prefix r)
--   s  switch session       (sesh-like)
--   d  close session        (tmux prefix d = detach-client)
--   x  close pane           (tmux prefix x)
--   z  zoom pane            (tmux prefix z)
-- ---------------------------------------------------------------------------
rex.bind("prefix/r", "client.tab.rename")
rex.bind("prefix/s", "session.switch")
rex.bind("prefix/d", "session.close")
rex.bind("prefix/x", "pane.close")
rex.bind("prefix/z", "pane.zoom")

-- ---------------------------------------------------------------------------
-- Copy mode  (tmux: prefix [ enters copy mode)
-- Rex has vim-like copy-mode keys built in once inside; yank happens there.
-- ---------------------------------------------------------------------------
rex.bind("prefix/[", "pane.copy_mode.enter")

-- ---------------------------------------------------------------------------
-- Panic / escape hatch
-- ---------------------------------------------------------------------------
rex.bind("prefix/q", "client.mode.exit_all")

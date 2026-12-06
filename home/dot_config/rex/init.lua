-- Rex server config, managed by chezmoi (~/vibes/machine-setup). Edit there, then
-- `chezmoi apply` and `rex config reload`. Reference: https://www.superlogical.com/rex/docs/reference/lua.md

local projects_dir = os.getenv("HOME") .. "/vibes"

-- One session per project folder, labelled with the folder's name: go to it, or create it
-- with a shell in that folder. Without `dir`, asks which folder in ~/vibes.
rex.action{
  name        = "open_project",
  title       = "Open Project",
  description = "Go to the session for a folder in ~/vibes, creating it if needed",
  keywords    = "project folder session vibes",
  args        = { dir = "string?" },
  run         = function(ctx, args)
    local list, err = rex.call("session.list", {})
    if list == nil then error(err, 0) end
    local sessions = {}
    for _, s in ipairs(list.sessions or {}) do sessions[s.label] = s.session_id end

    local dir = args.dir
    if dir == nil then
      local r, e = rex.exec({ "find", projects_dir, "-mindepth", "1", "-maxdepth", "1",
                              "-type", "d", "-not", "-name", ".*" }, { timeout = 10 })
      if r == nil then error(e, 0) end
      local names = {}
      for path in r.stdout:gmatch("[^\n]+") do table.insert(names, path:match("([^/]+)$")) end
      table.sort(names, function(a, b) return a:lower() < b:lower() end)
      local items = {}
      for _, name in ipairs(names) do
        table.insert(items, {
          id       = projects_dir .. "/" .. name,
          title    = name,
          subtitle = "~/vibes/" .. name,
          icon     = "folder",
          detail   = sessions[name] and "open" or nil,
        })
      end
      dir = rex.ui.pick{ title = "Open project", placeholder = "Filter projects", items = items }
      if dir == nil then return end
    end

    local name = (dir:gsub("/+$", "")):match("([^/]+)$")
    local id = sessions[name]
    if id == nil then
      local made, e = rex.call("session.create", {
        label = name,
        initial_windows = { {
          layout = rex.layout.block{ flavor = "com.superlogical.terminal.shell", options = { cwd = dir } },
        } },
      })
      if made == nil then error(e, 0) end
      id = made.session_id
    end
    -- Switching the app's view needs a client; from the CLI there may be none.
    pcall(rex.client.queue, "session.select", { session_id = id })
    return { session_id = id, label = name }
  end,
}

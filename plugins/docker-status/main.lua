local without_docker = {}

local function current()
  for _, session in ipairs(windgate.sessions() or {}) do
    if session.active and session.kind == "ssh" and session.state == "connected" then
      return session
    end
  end
end

local function refresh()
  local session = current()
  if not session or without_docker[session.id] then
    windgate.status(nil)
    return
  end

  local result = session:run("docker ps -q")
  if not result or result.code ~= 0 then
    without_docker[session.id] = true
    windgate.status(nil)
    return
  end

  local _, running = result.output:gsub("[^\n]+", "")
  windgate.status(running == 1 and "1 container" or running .. " containers")
end

windgate.every(15, refresh)
windgate.on("connect", refresh)

windgate.command{
  title = "List containers",
  menu = true,
  run = function(session)
    if session then
      session:send("docker ps\n")
    end
  end,
}

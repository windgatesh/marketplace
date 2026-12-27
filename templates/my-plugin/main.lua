windgate.command{
  title = "Server uptime",
  menu = true,
  run = function(session)
    if not session or session.kind ~= "ssh" then
      windgate.notify("Open a server first")
      return
    end

    local result, problem = session:run("uptime -p")
    if not result then
      windgate.notify("Couldn't ask", problem, "error")
      return
    end

    windgate.notify(session.title, result.output)
  end,
}

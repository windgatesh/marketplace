local limit = 90

local function full_disks(session)
  local result, problem = session:run("df -P -x tmpfs -x devtmpfs -x squashfs -x overlay 2>/dev/null || df -P")
  if not result then
    return nil, problem
  end

  local found = {}
  for line in result.output:gmatch("[^\n]+") do
    local used, mount = line:match("(%d+)%%%s+(/.*)$")
    if used and tonumber(used) >= limit then
      table.insert(found, mount .. " at " .. used .. "%")
    end
  end
  return found
end

windgate.on("connect", function(session)
  if session.kind ~= "ssh" then
    return
  end

  local found = full_disks(session)
  if found and #found > 0 then
    windgate.notify(session.title, table.concat(found, ", "), "error")
  end
end)

windgate.command{
  title = "Check this server's disks",
  menu = true,
  run = function(session)
    if not session or session.kind ~= "ssh" then
      windgate.notify("Open a server first")
      return
    end

    local found, problem = full_disks(session)
    if not found then
      windgate.notify("Couldn't check", problem, "error")
    elseif #found == 0 then
      windgate.notify(session.title, "Every disk is under " .. limit .. "%.", "success")
    else
      windgate.notify(session.title, table.concat(found, ", "), "error")
    end
  end,
}

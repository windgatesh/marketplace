local morning, evening = 8, 20
local last

local function part_of_day()
  local hour = tonumber(os.date("%H"))
  if hour >= morning and hour < evening then
    return "day"
  end
  return "night"
end

local function theme_for(part)
  local fallback = part == "day" and "paper" or "midnight"
  return windgate.storage.get(part) or fallback
end

local function follow()
  local part = part_of_day()
  if part == last then
    return
  end
  last = part
  windgate.set_theme(theme_for(part))
end

local function remember(part)
  return function()
    windgate.storage.set(part, windgate.theme())
    last = nil
    follow()
    windgate.notify("Saved", "This theme is now the one for the " .. part .. ".", "success")
  end
end

windgate.command{title = "Use this theme by day", run = remember("day")}
windgate.command{title = "Use this theme by night", run = remember("night")}
windgate.every(60, follow)
follow()

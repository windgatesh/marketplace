# Day and Night

Uses a light theme from 8:00 to 20:00 and a dark one the rest of the time, by your computer's clock.

It starts with **Paper** by day and **Midnight** by night.

## Choose your themes

1. Pick a theme in **Settings › Appearance**.
2. Open Search Everywhere with `Ctrl+Shift+P`.
3. Run **Use this theme by day** or **Use this theme by night**.

If you change the theme by hand, yours stays until the next change of the day, or until you restart Windgate.

## Change the hours

The hours are at the top of `main.lua`, in the plugins folder:

```lua
local morning, evening = 8, 20
```

Press **Reload** in **Settings › Plugins** afterwards. Updating the plugin puts the original hours back.

-- Limited to the mouse so horizontal touchpad scrolling keeps working in apps.
local mx_master = { inclusive = true, list = { "logitech-mx-master-3s-for-mac" } }

local function browser_is_active()
  local window = hl.get_active_window()
  if not window then
    return false
  end

  for _, tag in ipairs(window.tags or {}) do
    if tag:find("^chromium%-based%-browser") or tag:find("^firefox%-based%-browser") then
      return true
    end
  end

  return false
end

-- Separate down and up events because `send_shortcut` can leave the key stuck.
local function switch_tab(mods)
  return function()
    if not browser_is_active() then
      return
    end

    hl.dispatch(hl.dsp.send_key_state({ mods = mods, key = "Tab", state = "down" }))

    hl.timer(function()
      hl.dispatch(hl.dsp.send_key_state({ mods = mods, key = "Tab", state = "up" }))
    end, { timeout = 50, type = "oneshot" })
  end
end

o.bind("mouse_right", "Next browser tab", switch_tab("CTRL"), { device = mx_master })
o.bind("mouse_left", "Previous browser tab", switch_tab("CTRL SHIFT"), { device = mx_master })
o.bind("SUPER + mouse_right", "Next workspace", hl.dsp.focus({ workspace = "m+1" }), { device = mx_master })
o.bind("SUPER + mouse_left", "Previous workspace", hl.dsp.focus({ workspace = "m-1" }), { device = mx_master })

-- Swaps the side buttons: 275 is back, 276 is forward.
o.bind("mouse:275", "Forward", hl.dsp.send_shortcut({ mods = "", key = "mouse:276" }), { device = mx_master })
o.bind("mouse:276", "Back", hl.dsp.send_shortcut({ mods = "", key = "mouse:275" }), { device = mx_master })

-- The default matches any window with "Spotify" in its title, such as a browser tab.
o.rebind("SUPER + SHIFT + M", "Music", "omarchy-launch-or-focus '^spotify$' 'uwsm-app -- /usr/bin/spotify'")
o.rebind("SUPER + SHIFT + C", "Claude", { launch = "claude-desktop", focus = "^com.anthropic.Claude$" })
o.rebind("SUPER + SHIFT + G", "Antigravity", { launch = "antigravity", focus = "^antigravity$" })
o.rebind("SUPER + SHIFT + A", "ChatGPT", "omarchy-launch-or-focus-webapp '^chrome-chatgpt.com__' 'https://chatgpt.com'")
o.rebind("SUPER + SHIFT + D", "Discord", "omarchy-launch-or-focus-webapp '^chrome-discord.com__' 'https://discord.com/channels/@me'")
o.bind("SUPER + SHIFT + R", "Reddit", "omarchy-launch-or-focus-webapp '^chrome-www.reddit.com__' 'https://www.reddit.com/'")

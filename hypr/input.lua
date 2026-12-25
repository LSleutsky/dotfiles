hl.config({
  input = {
    natural_scroll = false,
    touchpad = {
      natural_scroll = true,
    },
  },
  gestures = {
    workspace_swipe_invert = true,
  },
})

hl.gesture({ fingers = 3, direction = "left", action = "unset" })
hl.gesture({ fingers = 3, direction = "right", action = "unset" })
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

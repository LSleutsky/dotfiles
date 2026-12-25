-- Limited to the mouse so horizontal touchpad scrolling keeps working in apps.
local mx_master = { inclusive = true, list = { "logitech-mx-master-3s-for-mac" } }

o.bind("mouse_right", "Next workspace", hl.dsp.focus({ workspace = "m+1" }), { device = mx_master })
o.bind("mouse_left", "Previous workspace", hl.dsp.focus({ workspace = "m-1" }), { device = mx_master })

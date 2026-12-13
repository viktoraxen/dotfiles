-- See https://wiki.hypr.land/configuring/core/autostart/
local gl = require("hyprland.globals")

hl.on("hyprland.start", function()
  hl.exec_cmd(gl.browser)
  hl.exec_cmd(gl.terminal)
  hl.exec_cmd("nm-applet")
  hl.exec_cmd("hyprpaper")
  hl.exec_cmd("waybar")
end)

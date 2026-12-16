local gl = require("hyprland.globals")

local waybar_dropdown_w = 600
local waybar_dropdown_h = 500
local waybar_h = 33

local x_expr = "monitor_w-" .. waybar_dropdown_w .. "-" .. gl.float_border_size
local y_pos = waybar_h .. "+" .. gl.float_border_size

hl.window_rule({
  name = "waybar_dropdown",
  match = {
    class = "^waybar_dropdown$",
  },
  float = true,
  size = { waybar_dropdown_w, waybar_dropdown_h },
  move = { x_expr, y_pos },
  border_color = "#16161d",
  border_size = gl.float_border_size,
})

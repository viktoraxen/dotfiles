local waybar_dropdown_w = 600
local waybar_dropdown_h = 500

hl.window_rule({
  name = "waybar_dropdown",
  match = {
    class = "^waybar_dropdown$",
  },
  float = true,
  size = { waybar_dropdown_w, waybar_dropdown_h },
  move = { "monitor_w", 0 },
})

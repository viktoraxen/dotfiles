local gl = require("hyprland.globals")
local sup = "SUPER"

-- Example binds, see https://wiki.hypr.land/configuring/core/binds/ for more
hl.bind(sup .. " + Q", hl.dsp.exec_cmd(gl.terminal))
local closeWindowBind = hl.bind(sup .. " + C", hl.dsp.window.close())
-- closeWindowBind:set_enabled(false)
hl.bind(
  sup .. " + M",
  hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
)
hl.bind(sup .. " + E", hl.dsp.exec_cmd(gl.fileManager))
hl.bind(sup .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(sup .. " + R", hl.dsp.exec_cmd(gl.menu))
hl.bind(sup .. " + P", hl.dsp.window.pseudo())
hl.bind(sup .. " + J", hl.dsp.layout("togglesplit")) -- dwindle only
hl.bind(sup .. " + L", hl.dsp.exec_cmd(gl.lock))

-- Move focus with mainMod + arrow keys
hl.bind(sup .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(sup .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(sup .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(sup .. " + down", hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
  local key = i % 10 -- 10 maps to key 0
  hl.bind(sup .. " + " .. key, hl.dsp.focus({ workspace = i }))
  hl.bind(sup .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Example special workspace (scratchpad)
hl.bind(sup .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(sup .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(sup .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(sup .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(sup .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(sup .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind(
  "XF86AudioRaiseVolume",
  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
  { locked = true, repeating = true }
)
hl.bind(
  "XF86AudioLowerVolume",
  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
  { locked = true, repeating = true }
)
hl.bind(
  "XF86AudioMute",
  hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
  { locked = true, repeating = true }
)
hl.bind(
  "XF86AudioMicMute",
  hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
  { locked = true, repeating = true }
)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

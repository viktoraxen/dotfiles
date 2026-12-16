-- Hyprland config for the hyprlogin greeter session.
-- https://wiki.hypr.land/Configuring/Start/

hl.on("hyprland.start", function()
  hl.exec_cmd("hyprlogin /etc/hyprlogin/hyprlogin.conf")
end)

hl.monitor({
  output = "",
  mode = "preferred",
  position = "auto",
  scale = "auto",
})

hl.config({
  input = {
    kb_layout = "se",
    kb_variant = ",azerty",
    kb_options = "ctrl:nocaps",
  },
})

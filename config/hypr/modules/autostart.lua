
local startup_apps = {
  { cmd = "swaync", args = {} },
  { cmd = "waybar", args = {} },
  { cmd = "nm-applet", args = {} },
  { cmd = "awww-daemon", args = {} },
}

hl.on("hyprland.start", function ()
        for _, app in ipairs(startup_apps) do
          hl.exec_cmd(app.cmd, app.args)
        end
end)

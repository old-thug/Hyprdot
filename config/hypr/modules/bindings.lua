local mainMod = "SUPER"

hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd(Terminal))
hl.bind(mainMod .. " + n",      hl.dsp.exec_cmd("emacs"))
hl.bind(mainMod .. " + R ",     hl.dsp.exec_cmd(Menu))
hl.bind(mainMod .. " + B ",     hl.dsp.exec_cmd(Browser))
hl.bind(mainMod .. " + E ",     hl.dsp.exec_cmd(Explorer))
hl.bind(mainMod .. " + W ",     hl.dsp.exec_cmd(Config .. "/scripts/wallpaper_switcher.lua"))
hl.bind(mainMod .. " + M ",     hl.dsp.exit())
hl.bind(mainMod .. " + Q ",     hl.dsp.window.close())
hl.bind(mainMod .. " + J ",     hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + F ",     hl.dsp.window.fullscreen())


hl.bind(mainMod .. " + left ",     hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right ",    hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up ",       hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down ",     hl.dsp.focus({ direction = "down" }))

for i = 1, 10 do
   local key = i % 10
   hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
   hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

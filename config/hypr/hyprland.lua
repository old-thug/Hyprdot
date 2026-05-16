
-- Global Values
Terminal = "kitty"
Explorer = "thunar"
Menu = "~/.config/rofi/launchers/type-3/launcher.sh"
Browser = "firefox"

Config = "/home/dry/.config/hypr"

require "modules.monitor"
require "modules.autostart"
require "modules.bindings"

hl.config({
      general = {
         gaps_in = 5,
         gaps_out = 12,
         border_size = 2,
         col = {
            active_border = "rgba(0a0a05ff)",
            inactive_border = "rgba(00000000)",
         },
         -- Resize by dragging borders
         resize_on_border = true,
         layout = "dwindle",
      },

      decoration = {
         active_opacity = 1.0,
         inactive_opacity = 0.6,
         
         rounding = 10,
      }
})

hl.config({
    dwindle = {
        preserve_split = true, -- You probably want this
    },
})


hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        follow_mouse = 1,

        sensitivity = 0.2, -- -1.0 - 1.0, 0 means no modification.

        touchpad = {
            natural_scroll = true,
        },
    },
})

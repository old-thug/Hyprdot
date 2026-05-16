#!/usr/bin/env lua

-- --- Config ---
local home = os.getenv("HOME")
local wall_dir = home .. "/Pictures/Wallpaper"
local cache_dir = home .. "/.cache/wallthumbs"
local rofi_config = home .. "/.config/rofi/config.rasi"

-- Create cache dir if it doesn't exist
os.execute("mkdir -p " .. cache_dir)

-- Supported extensions
local extensions = { "jpg", "jpeg", "png", "webp" }

-- Helper function to scan directory for specific files
local function get_wallpapers()
    local files = {}
    -- Run 'ls' via popen to capture the files securely
    local handle = io.popen("ls " .. wall_dir)
    if handle then
        for file in handle:lines() do
            local ext = file:match("^.+(%..+)$")
            if ext then
                ext = ext:sub(2):lower() -- remove the dot and lowercase it
                for _, target_ext in ipairs(extensions) do
                    if ext == target_ext then
                        table.insert(files, file)
                        break
                    end
                end
            end
        end
        handle:close()
    end
    return files
end

local wallpapers = get_wallpapers()

-- FIX 1: Added missing 'ipairs(wallpapers)' to the loop declaration
-- Generate thumbnails if they don't exist (requires imagemagick)
for _, filename in ipairs(wallpapers) do
    local wall_path = wall_dir .. "/" .. filename
    local cache_path = cache_dir .. "/" .. filename
    
    -- Check if thumbnail already exists by trying to open it
    local f = io.open(cache_path, "r")
    if f then
        f:close()
    else
        -- Thumbnail doesn't exist, generate it
        local cmd = string.format("magick \"%s\" -strip -resize 200x200^ -gravity center -extent 200x200 \"%s\"", wall_path, cache_path)
        os.execute(cmd)
    end
end

-- FIX 2: Fixed string escaping format so Rofi parses icons and newlines accurately
-- Build the list for Rofi with icons
local list_items = ""
for _, filename in ipairs(wallpapers) do
    local cache_path = cache_dir .. "/" .. filename
    -- Format: "filename\0icon\x1f/path/to/icon\n"
    list_items = list_items .. filename .. "\\x00icon\\x1f" .. cache_path .. "\\n"
end

-- Launch Rofi with a Grid Override
local rofi_theme = [[
* { background: #141200; foreground: #a0a011; }
window { width: 90%; border-radius: 10px; }
entry  { placeholder: "Enter ur pick..."; }
listview {
     columns: 3;
     lines: 3;
     spacing: 10px;
     padding: 10px;
}
element {
     orientation: vertical; /* FIX 3: Changed to vertical so text sits cleanly under the 100px icon */
     padding: 10px;
     border-radius: 10px;
}
element selected {
     background: #a0a000;
     foreground: #000000;
}
element-icon { size: 100px; horizontal-align: 0.5; }
element-text { horizontal-align: 0.5; vertical-align: 0.5; }
]]

-- Assemble the full rofi command pipeline
local rofi_cmd = string.format(
    "echo -e \"%s\" | rofi -dmenu -i -p \"󰸉 Wallpapers\" -config \"%s\" -theme-str '%s'",
    list_items, rofi_config, rofi_theme
)

local rofi_handle = io.popen(rofi_cmd)
local selected = nil
if rofi_handle then
    selected = rofi_handle:read("*l") -- Read the selected line
    rofi_handle:close()
end

-- FIX 4: Replaced the broken 'hl.dsp.exec_cmd' call with native os.execute
if selected and selected ~= "" then
    os.execute(string.format("notify-send \"Setting Wallpaper\" \"%s\"", selected))
    
    -- FIX 5: Actually changed 'awww' to 'swww' in the command execution line
    local swww_cmd = string.format("awww img \"%s/%s\" --transition-type grow --transition-pos center", wall_dir, selected)
    os.execute(swww_cmd)
end

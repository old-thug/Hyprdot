PACKAGES=(
    hyprland
    waybar
    swaync
    swww
    kitty
    rofi
    networkmanager
    network-manager-applet
)

set -x

sudo pacman -S --needed "${PACKAGES[@]}"

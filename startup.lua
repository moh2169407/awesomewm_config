local awful = require("awful")

-- Restores the wallpapers on start
awful.spawn("nitrogen --restore")

-- Starts up the compositor glx
awful.spawn("picom")

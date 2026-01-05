local gears = require("gears.filesystem")

local M = {
    terminal = "kitty",
    editor = "nvim",
    modKey = "Mod4",
    configDir = gears.get_dir("config"),
    browser = "firefox"
}


return M

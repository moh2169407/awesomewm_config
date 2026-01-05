local awful = require("awful")
local beautiful = require("beautiful")
local mappings = require("mappings")


awful.rules.rules = {
    -- Spawns Browser window in tag 2
    {
        rule = {class = "firefox"},
        properties = {tag = "2"},
        callback = function (c)
            local screen = awful.screen.focused()
            local tag = screen.tags[2]
            if tag then
                tag:view_only()
            end
        end
    },

    -- Default rules for every window
    { rule = { },
      properties = {
            border_width = beautiful.border_width,
            border_color = beautiful.border_normal,
            focus = awful.client.focus.filter,
            raise = true,
            screen = awful.screen.preferred,
            placement = awful.placement.no_overlap+awful.placement.no_offscreen,
            keys = mappings.windowKeys(),
            -- opacity = 1,
     }
    },
}

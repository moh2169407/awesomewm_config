local gears = require("gears")
local awful = require("awful")

local globals = require("globals")

-- 1 Right Click
-- 2 Scroll Wheel Click
-- 3 Left Click

--@class Mappings
local M = {}

--@return table
M.tagListButtons = function ()
    return gears.table.join(
        -- Views a tag on click
        awful.button({}, 1, function (tag)
            tag:view_only()
        end),

        -- Moves the current focused window to pressed tag
        awful.button({globals.modKey}, 1, function(tag)
            if client.focus then
                client.focus:move_to_tag(tag)
            end
        end),

        -- Lets you view and change window in different tags
        -- inside current tag
        awful.button({}, 3, awful.tag.viewtoggle),

        awful.button({globals.modKey}, 3, function(tag)
            if client.focus then
                client.focus:toggle_tag(tag)
            end
        end)
    )
end

--@return table
M.globalKeys = function ()
    local keys = gears.table.join(
        -- Opens a terminal
        awful.key({globals.modKey}, "Return", function () awful.spawn(globals.terminal) end),
        -- Open a browser
        awful.key({globals.modKey}, "b", function () awful.spawn(globals.browser) end),
        -- Quit Awesome
        awful.key({globals.modKey, "Shift"}, "c", function () awesome.quit() end)
    )

    for i=1, 9 do
         keys = gears.table.join(keys,
            -- Switches to different tags
            awful.key({globals.modKey}, "#" .. (i + 9), function ()
                local screen = awful.screen.focused()
                local tag = screen.tags[i]
                if tag then
                    tag:view_only()
                end
            end),

            -- Move window to different tags
            awful.key({globals.modKey, "Shift"}, "#" .. (i + 9), function ()
               if client.focus then
                    local tag = client.focus.screen.tags[i]
                    if tag then
                        client.focus:move_to_tag(tag)
                    end
               end
            end),

            -- Goes to next tag
            awful.key({globals.modKey}, "Right", awful.tag.viewnext),

            -- Goes to previous tag
            awful.key({globals.modKey}, "Left", awful.tag.viewprev),

            -- Moving the focus window

            -- Swap up
            awful.key({globals.modKey, "Shift"}, "k", function () awful.client.swap.global_bydirection("up") end),
            -- Swap down
            awful.key({globals.modKey, "Shift"}, "j", function () awful.client.swap.global_bydirection("down") end),
            -- Swap left
            awful.key({globals.modKey, "Shift"}, "h", function() awful.client.swap.global_bydirection("left") end),
            -- Swap right
            awful.key({globals.modKey, "Shift"}, "l", function() awful.client.swap.global_bydirection("right") end),



            -- Move up
            awful.key({globals.modKey}, "k", function () awful.client.focus.global_bydirection("up") end),
            -- Move down
            awful.key({globals.modKey}, "j", function () awful.client.focus.global_bydirection("down") end),
            -- Move left
            awful.key({globals.modKey}, "h", function() awful.client.focus.global_bydirection("left") end),
            -- Move right
            awful.key({globals.modKey}, "l", function() awful.client.focus.global_bydirection("right") end),

            -- Reloads Awesome
            awful.key({globals.modKey, "Shift"}, "r", awesome.restart)



        )
    end
    return keys

end


M.windowKeys = function ()
   return gears.table.join(
        -- Closes a window
        awful.key({globals.modKey}, "q", function (c)
               c:kill()
        end),


    awful.key({globals.modKey}, "f",
        function (c)
            c.fullscreen = not c.fullscreen
            c:raise()
        end)
    )
end

return M

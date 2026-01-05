local awful = require("awful")

M = {}

M.tagNames =  { "1", "2", "3", "4", "5", "6", "7", "8", "9"}


M.myTagLayout = {
    awful.layout.suit.tile,
    awful.layout.suit.max.fullscreen,
    awful.layout.suit.floating,
    awful.layout.suit.tile.left,
    awful.layout.suit.tile.left,
    awful.layout.suit.tile.left,
    awful.layout.suit.tile.left,
    awful.layout.suit.tile.left,
    awful.layout.suit.tile.left,
}


M.attachTagsScreen = function(screen)
    awful.tag(M.tagNames, screen, M.myTagLayout)
end

M.createTagList = function (screen, tagListButtons)
   return awful.widget.taglist {
        screen = screen,
        filter =  awful.widget.taglist.filter.noempty,
        buttons = tagListButtons
    }
end

return M



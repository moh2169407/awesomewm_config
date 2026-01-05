local beautfiul = require("beautiful")

client.connect_signal("focus", function (c)
    c.border_width = 1
    c.border_color = beautfiul.border_focus
end)

client.connect_signal("unfocus", function (c)
    c.border_color = beautfiul.border_normal
    c.border_width = 0
end)

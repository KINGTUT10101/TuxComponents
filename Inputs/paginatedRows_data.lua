local tux = require ("libs.tux")

local data = {
    {
        type = "const",
        arg = {
            page = 1,
            lineSize = nil,
            data = {
                "Test1",
                "Test2",
                "Test3",
                "Test4",
                "Test5",
                "Test6",
                "Test7",
                "Test8",
                "Test9",
                "Test10",
                "Test11",
                "Test12",
            },
            itemFunc = function (item, x, y, w, h)
                tux.show.button ({
                    text = tostring (item)
                }, x, y, w, h)

                -- print (item, x, y, w, h)
            end,
        },
    },
    {
        type = "x"
    },
    {
        type = "y"
    },
    {
        type = "w"
    },
    {
        type = "h"
    },
}

return data
local tux = require ("libs.tux")

local function component (opt, x, y, w, h)
    tux.show.button ({
        text = "This is a test!"
    }, x, y, w, h)
end

return component
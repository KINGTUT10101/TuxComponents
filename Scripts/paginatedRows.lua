local tux = require ("libs.tux")

local function paginatedRows (opt, w, h)
    tux.layout.nextLine ()

    local page, lineSize, data, itemFunc = opt.page, opt.size, opt.data, opt.itemFunc
    local grid = tux.layoutData.gridStack[#tux.layoutData.gridStack]

    local rawLineSize = math.min (lineSize or grid.maxLineSize, grid.maxLineSize)
    local trueLineSize = rawLineSize + grid.margins.top + grid.margins.bottom + grid.padding.top + grid.padding.bottom
    local remainingSpace = math.min (h or tux.layout.remainingOverallSize (), tux.layout.remainingOverallSize ())

    local itemsPerPage = math.floor (remainingSpace / trueLineSize)
    if itemsPerPage ~= itemsPerPage then
        itemsPerPage = 0
    end
    local startIndex = itemsPerPage * (page - 1) + 1
    local maxPage = math.ceil(#data / itemsPerPage)

    if maxPage ~= maxPage or maxPage == math.huge then
        maxPage = 1
    end

    for i = startIndex, startIndex + itemsPerPage - 1 do
        local item = data[i]

        if not item then
            break
        end

        itemFunc (item, tux.layout.nextItem ({}, "100%", rawLineSize))
        
        tux.layout.nextLine ()
    end

    return page, maxPage
end

local page, maxPage = 1, 1
local lineHeight = 25

local function component (opt, x, y, w, h)
    tux.layout.pushOrigin ({}, x, y, w, h)
    tux.layout.pushGrid ({
        maxOverallSize = h,
        maxLineSize = lineHeight,
        maxLineLength = w,
        -- padding = {
        --     y = 3,
        -- },
         margins = {
            y = 3,
        },
    }, 0, 0)

    -- Menu controls
    tux.layout.pushNestedGrid ({
        padding = {x = 3},
        -- margins = {x = 3},
        maxLineSize = lineHeight,
    }, {}, "100%", "100%")

        if tux.show.button ({
            text = "Prev"
        }, tux.layout.nextItem ({}, "25%", "100%")) == "end" then
            page = math.max (1, page - 1)
        end

        tux.show.label ({
            text = page .. " / " .. maxPage,
        }, tux.layout.nextItem ({}, "50%", "100%"))

        if tux.show.button ({
            text = "Next"
        }, tux.layout.nextItem ({}, "25%", "100%")) == "end" then
            page = math.min (maxPage, page + 1)
        end

        opt.page = page

    tux.layout.popGrid ()
    
    page, maxPage = paginatedRows (opt)

    tux.layout.popGrid ()

    tux.show.label ({
        colors = tux.style.expandColor ({0, 0, 0, 1}, {0.35, 0.35, 0.35, 1})
    }, 0, 0, w, h)
    tux.layout.popOrigin ()
end

return component
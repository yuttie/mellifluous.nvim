local M = {}
local color = require("mellifluous.color")
local oklab_utils = require("mellifluous.utils.oklab")

local colorset_name = "hydrangea"

local function oklch_to_hex(oklch)
    local oklab = oklab_utils.oklch2oklab(oklch)
    local rgb = oklab_utils.oklab2rgb(oklab)
    local hex = oklab_utils.rgb2hex(rgb)
    return hex
end

function M.get_bg_dark()
    local gray = color.new(oklch_to_hex({ l = 50, c =  2.0, h = 271.04 }))
    return gray:lightened(-30)
end

function M.get_bg_light()
    local gray = color.new(oklch_to_hex({ l = 10, c =  2.0, h = 271.04 }))
    return gray:lightened(-20)
end

function M.get_colors_dark(bg)
    local fg = bg:lightened(60)

    local gray        = color.new(oklch_to_hex({ l = 50, c =  2.0, h = 271.04 }))
    local red         = color.new(oklch_to_hex({ l = 50, c = 22.0, h = 352.63 }))
    local yellowgreen = color.new(oklch_to_hex({ l = 50, c =  8.0, h = 117.85 }))
    local green       = color.new(oklch_to_hex({ l = 50, c =  8.0, h = 133.66 }))
    local teal        = color.new(oklch_to_hex({ l = 50, c =  8.0, h = 195.89 }))
    local cyan        = color.new(oklch_to_hex({ l = 50, c =  7.0, h = 224.90 }))
    local skyblue     = color.new(oklch_to_hex({ l = 50, c =  7.0, h = 253.51 }))
    local blue        = color.new(oklch_to_hex({ l = 50, c =  9.0, h = 265.57 }))
    local violet      = color.new(oklch_to_hex({ l = 50, c = 15.0, h = 299.18 }))
    local magenta     = color.new(oklch_to_hex({ l = 50, c =  9.0, h = 332.05 }))

    return {
        main_keywords = blue:lightened(10),
        other_keywords = magenta:lightened(10),
        types = magenta:lightened(20),
        operators = gray:lightened(20),
        strings = skyblue:lightened(10),
        functions = skyblue:lightened(40),
        constants = cyan:lightened(20),
        comments = gray:lightened(0),
        fg = fg,
        bg = bg,
        red = red, -- errors, deletes, bad spellings
        orange = red, -- warnings, changes, other (strange) spellings
        green = green, -- staged, additions
        blue = blue, -- information, new files
        purple = violet, -- hints, merge
        yellow = yellowgreen,
    }
end

function M.get_colors_light(bg)
    local fg = bg:with_lightness(12)

    local gray        = color.new(oklch_to_hex({ l = 10, c =  2.0, h = 271.04 }))
    local red         = color.new(oklch_to_hex({ l = 10, c = 22.0, h = 352.63 }))
    local yellowgreen = color.new(oklch_to_hex({ l = 10, c =  8.0, h = 117.85 }))
    local green       = color.new(oklch_to_hex({ l = 10, c =  8.0, h = 133.66 }))
    local teal        = color.new(oklch_to_hex({ l = 10, c =  8.0, h = 195.89 }))
    local cyan        = color.new(oklch_to_hex({ l = 10, c =  7.0, h = 224.90 }))
    local skyblue     = color.new(oklch_to_hex({ l = 10, c =  7.0, h = 253.51 }))
    local blue        = color.new(oklch_to_hex({ l = 10, c =  9.0, h = 265.57 }))
    local violet      = color.new(oklch_to_hex({ l = 10, c = 15.0, h = 299.18 }))
    local magenta     = color.new(oklch_to_hex({ l = 10, c =  9.0, h = 332.05 }))

    return {
        main_keywords = blue,
        other_keywords = cyan,
        types = magenta,
        operators = gray,
        strings = skyblue,
        functions = skyblue,
        constants = cyan,
        comments = gray,
        fg = fg,
        bg = bg,
        red = red, -- errors, deletes, bad spellings
        orange = red, -- warnings, changes, other (strange) spellings
        green = green, -- staged, additions
        blue = blue, -- information, new files
        purple = violet, -- hints, merge
        yellow = yellowgreen,
    }
end

function M.get_ui_color_base_lightness(is_bg_dark)
    return is_bg_dark and 10 or 50
end

function M.get_config()
    return {
    }
end

return M

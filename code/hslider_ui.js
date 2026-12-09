outlets = 4

mgraphics.init()
mgraphics.autofill = 0
mgraphics.relative_coords = 0

var lcdcolor = [0.993, 0.654, 0.155, 1.0]
var lcdbgcolor = [0.118, 0.118, 0.118, 1.0]
var inactivelcdcolor = [0.475, 0.475, 0.475, 1.0]
var hovercolor = [
    inactivelcdcolor[0] * 1.7,
    inactivelcdcolor[1] * 1.7,
    inactivelcdcolor[2] * 1.7,
    1.0,
]

var val = 0

var last_x
var last_y

var click_x
var click_y

var hover = 0

function set_lcdcolor(r, g, b, a) {
    lcdcolor = [r, g, b, a]
    refresh()
    mgraphics.redraw()
}

function set_lcdbgcolor(r, g, b, a) {
    lcdbgcolor = [r, g, b, a]
    refresh()
    mgraphics.redraw()
}

function set_inactivelcdcolor(r, g, b, a) {
    inactivelcdcolor = [r, g, b, a]
    hovercolor = [
        inactivelcdcolor[0] * 1.7,
        inactivelcdcolor[1] * 1.7,
        inactivelcdcolor[2] * 1.7,
        1.0,
    ]
    refresh()
    mgraphics.redraw()
}

function set_value(x) {
    val = x
    refresh()
    mgraphics.redraw()
}

// mouse

function mouse_state(x, y) {
    click_x = x
    click_y = y

    mgraphics.redraw()
}

function onidle(x, y, button, cmd, shift, capslock, option, ctrl) {
    hover = 1
    mgraphics.redraw()
}

function onidleout(x, y) {
    hover = 0
    mgraphics.redraw()
}

function onclick(x, y, but, cmd, shift, capslock, option, ctrl) {
    if (hover) {
        outlet(0, val)
        outlet(2, "bang")
        outlet(3, "offset")
    }
    last_x = x
    last_y = y
}

function ondblclick(x, y) {
    if (hover == 1) {
        val = 0
        outlet(0, val)
    }
    mgraphics.redraw()
}

function ondrag(x, y, but, cmd, shift, capslock, option, ctrl) {
    var dy = 0,
        d2y = 0
    var dx = 0,
        d2x = 0

    var delta_x
    var delta_y

    if (!but) {
        if (hover > 0) {
            max.pupdate(click_x, click_y)
        }
        max.showcursor()
        mgraphics.redraw()
    } else if (hover > 0) {
        dy = y - last_y
        dx = x - last_x

        if (shift) {
            delta_x = 0.0025
            delta_y = 0.0025
        } else {
            delta_x = 0.0175
            delta_y = 0.0175
        }

        if (dx > 0) {
            d2x = Math.floor(dx) * delta_x
        }

        if (dx < 0) {
            // TODO: value assigned but never read
            d2x = Math.ceil(dx) * delta_x
        }

        if (dy > 0) {
            d2y = Math.floor(dy) * delta_y
        }

        if (dy < 0) {
            d2y = Math.ceil(dy) * delta_y
        }

        if (hover == 1) {
            val = clamp(val - d2y, 0, 1)
            outlet(0, val)
        }

        max.hidecursor()
        last_x = x
        last_y = y

        mgraphics.redraw()
    }
}

// paint

function paint() {
    mgraphics.set_line_width(1.5)

    mgraphics.set_line_cap("none")
    mgraphics.set_line_join("square")

    with (mgraphics) {
        set_source_rgba(inactivelcdcolor)
        rectangle_rounded(2, 2, 25, 7, 4, 4)
        fill()

        set_source_rgba(lcdbgcolor)
        rectangle_rounded(3, 3, 23, 5, 2, 2)
        fill()

        if (hover) {
            set_source_rgba(hovercolor)
        } else {
            if (val <= 0) {
                set_source_rgba(inactivelcdcolor)
            } else {
                set_source_rgba(lcdcolor)
            }
        }

        rectangle(4, 4, 1 + val * 20, 3)
        fill()
    }
}

// utility functions

function clamp(num, min, max) {
    return num <= min ? min : num >= max ? max : num
}

function remap(num, inMin, inMax, outMin, outMax) {
    // Range check
    if (inMin == inMax) {
        return None
    }

    if (outMin == outMax) {
        return None
    }
    // Check reversed input range
    var reverseInput = false
    var oldMin = Math.min(inMin, inMax)
    var oldMax = Math.max(inMin, inMax)

    if (oldMin != inMin) {
        reverseInput = true
    }
    // Check reversed output range
    var reverseOutput = false
    var newMin = Math.min(outMin, outMax)
    var newMax = Math.max(outMin, outMax)

    if (newMin != outMin) {
        reverseOutput = true
    }

    var portion = ((num - oldMin) * (newMax - newMin)) / (oldMax - oldMin)

    if (reverseInput) {
        portion = ((oldMax - num) * (newMax - newMin)) / (oldMax - oldMin)
    }

    var result = portion + newMin

    if (reverseOutput) {
        result = newMax - portion
    }

    return result
}

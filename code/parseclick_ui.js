inlets = 1
outlets = 2

var hover = 0
var msg00 = "Label 1"
var msg01 = "Label 2"
var msg02 = "Label 3"
var msg03 = "Label 4"
var msg04 = "Label 5"
var p00 = "param_0"
var p01 = "param_1"
var p02 = "param_2"
var p03 = "param_3"
var p04 = "param_4"

function set_hover(x) {
    hover = x
    refresh()
}

function set_msg00(x, y) {
    msg00 = x
    p00 = y
    refresh()
}

function set_msg01(x, y) {
    msg01 = x
    p01 = y
    refresh()
}

function set_msg02(x, y) {
    msg02 = x
    p02 = y
    refresh()
}

function set_msg03(x, y) {
    msg03 = x
    p03 = y
    refresh()
}

function set_msg04(x, y) {
    msg04 = x
    p04 = y
    refresh()
}

function bang() {
    if (hover == 1) {
        outlet(0, msg00)
        outlet(1, p00)
    }
    if (hover == 2) {
        outlet(0, msg01)
        outlet(1, p01)
    }
    if (hover == 3) {
        outlet(0, msg02)
        outlet(1, p02)
    }
    if (hover == 4) {
        outlet(0, msg03)
        outlet(1, p03)
    }
    if (hover == 5) {
        outlet(0, msg04)
        outlet(1, p04)
    }
}

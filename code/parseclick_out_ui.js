inlets = 1
outlets = 1

var hover = 0

function set_hover(x) {
    hover = x
    refresh()
}

function bang() {
    if (hover == 0) {
        outlet(0, "bang")
    }
}

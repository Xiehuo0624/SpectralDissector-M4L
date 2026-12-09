outlets = 1;

mgraphics.init();
mgraphics.autofill = 0;
mgraphics.relative_coords = 0;

var lcdcolor = [0.993, 0.654, 0.155, 1.0];
var lcdbgcolor = [0.118, 0.118, 0.118, 1.0];
var inactivelcdcolor = [0.475, 0.475, 0.475, 1.0];
var hovercolor = [
    inactivelcdcolor[0] * 1.7,
    inactivelcdcolor[1] * 1.7,
    inactivelcdcolor[2] * 1.7,
    1.0,
];

function set_lcdcolor(r, g, b, a) {
    lcdcolor = [r, g, b, a];
    refresh();
    mgraphics.redraw();
}

function set_lcdbgcolor(r, g, b, a) {
    lcdbgcolor = [r, g, b, a];
    refresh();
    mgraphics.redraw();
}

function set_inactivelcdcolor(r, g, b, a) {
    inactivelcdcolor = [r, g, b, a];
    hovercolor = [
        inactivelcdcolor[0] * 1.7,
        inactivelcdcolor[1] * 1.7,
        inactivelcdcolor[2] * 1.7,
        1.0,
    ];
    refresh();
    mgraphics.redraw();
}

var hover = 0;
var val = 0;

function set_value(x) {
    val = x;
    outlet(0, val);
    mgraphics.redraw();
}

function msg_int(x) {
    val = x;
    outlet(0, val);
    mgraphics.redraw();
}

function bang() {
    mgraphics.redraw();
}

function onidle(x, y, button, cmd, shift, capslock, option, ctrl) {
    hover = 0;
    if (x > 2 && x < 13) {
        if (y > 1 && y < 71) hover = 1;
        if (y > 79 && y < 149) hover = 2;
    }
    mgraphics.redraw();
}

function onidleout(x, y) {
    hover = 0;
    mgraphics.redraw();
}

function onclick(x, y, but, cmd, shift, capslock, option, ctrl) {
    if (hover == 1) {
        val = 0;
        outlet(0, val);
    }
    if (hover == 2) {
        val = 1;
        outlet(0, val);
    }
    mgraphics.redraw();
}

function paint() {
    mgraphics.set_line_cap("round");
    mgraphics.set_line_join("round");
    mgraphics.set_line_width(1.5);

    with (mgraphics) {
        // Draw Top Button (Value = 0)
        var fillcolor = inactivelcdcolor;
        if (val == 0) {
            fillcolor = lcdcolor;
        } else if (hover == 1) {
            fillcolor = hovercolor;
        }

        set_source_rgba(fillcolor);
        rectangle_rounded(2, 1, 11, 70, 2, 2);
        fill();

        // Top Icon: Vertical 3 stripes (|||)
        set_source_rgba(lcdbgcolor);
        
        move_to(4.5, 32.25);
        line_to(4.5, 39.75);
        stroke();
        
        move_to(7.5, 32.25);
        line_to(7.5, 39.75);
        stroke();
        
        move_to(10.5, 32.25);
        line_to(10.5, 39.75);
        stroke();

        // Draw Bottom Button (Value = 1)
        if (val == 1) {
            fillcolor = lcdcolor;
        } else if (hover == 2) {
            fillcolor = hovercolor;
        } else {
            fillcolor = inactivelcdcolor;
        }

        set_source_rgba(fillcolor);
        rectangle_rounded(2, 79, 11, 70, 2, 2);
        fill();

        // Bottom Icon: Horizontal 3 stripes (三)
        set_source_rgba(lcdbgcolor);
        
        move_to(3.75, 111);
        line_to(11.25, 111);
        stroke();
        
        move_to(3.75, 114);
        line_to(11.25, 114);
        stroke();
        
        move_to(3.75, 117);
        line_to(11.25, 117);
        stroke();
    }
}
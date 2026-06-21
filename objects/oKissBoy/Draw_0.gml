/// oKissBoy : Draw
lean_t = lerp(lean_t, (is_kissing ? 1 : 0), 0.15);

var _lean = lean_t * -10;   // lean left toward girl
var _hx   = _lean - 2;

var _skin = make_color_rgb(220, 180, 150);
var _hair = make_color_rgb(55, 35, 15);

// Shadow
draw_set_color(make_color_rgb(20, 20, 20));
draw_set_alpha(0.22);
draw_ellipse(x - 12, y + 2, x + 12, y + 6, false);
draw_set_alpha(1);

// Legs (school slacks)
draw_set_color(make_color_rgb(40, 40, 55));
draw_rectangle(x - 5, y - 2, x - 1, y + 16, false);
draw_rectangle(x + 1, y - 2, x + 5, y + 16, false);

// Torso (dark jacket)
draw_set_color(make_color_rgb(35, 45, 85));
draw_rectangle(x + _lean - 10, y - 40, x + _lean + 10, y - 4, false);

// Collar
draw_set_color(c_white);
draw_rectangle(x + _lean - 3, y - 36, x + _lean + 3, y - 26, false);

// Arms
draw_set_color(_skin);
if (is_kissing) {
    // Reach toward girl
    draw_line_width(x + _lean - 8, y - 28, x + _lean - 20, y - 18, 3);
} else {
    draw_line_width(x - 8, y - 28, x - 10, y - 14, 3);
    draw_line_width(x + 8, y - 28, x + 10, y - 14, 3);
}

// Head
draw_set_color(_skin);
draw_circle(x + _hx, y - 50, 11, false);

// Hair (short, slightly spiky)
draw_set_color(_hair);
draw_rectangle(x + _hx - 11, y - 62, x + _hx + 11, y - 50, false);
draw_triangle(x + _hx - 8, y - 62, x + _hx - 3, y - 68, x + _hx + 1, y - 62, false);
draw_triangle(x + _hx + 1, y - 62, x + _hx + 5, y - 68, x + _hx + 9, y - 62, false);

// Eyes — closed when kissing, glancing left when not
if (!is_kissing) {
    draw_set_color(c_black);
    draw_circle(x + _hx - 6, y - 51, 1.5, false);
    draw_circle(x + _hx - 3, y - 51, 1.5, false);
} else {
    draw_set_color(c_black);
    draw_line(x + _hx - 8, y - 51, x + _hx - 4, y - 52);
    draw_line(x + _hx - 4, y - 52, x + _hx - 1, y - 51);
}

// Blush when kissing
if (is_kissing) {
    draw_set_color(make_color_rgb(255, 140, 140));
    draw_set_alpha(0.5);
    draw_ellipse(x + _hx - 6, y - 53, x + _hx + 1, y - 50, false);
    draw_set_alpha(1);
}

draw_set_color(c_white);

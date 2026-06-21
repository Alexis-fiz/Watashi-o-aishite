/// oKissGirl : Draw
lean_t = lerp(lean_t, (is_kissing ? 1 : 0), 0.15);

var _lean  = lean_t * 10;   // horizontal lean toward boy (right)
var _hx    = _lean + 2;     // head follows slightly more

var _skin = make_color_rgb(255, 210, 170);
var _hair = make_color_rgb(50, 25, 5);

// Shadow
draw_set_color(make_color_rgb(20, 20, 20));
draw_set_alpha(0.22);
draw_ellipse(x - 12, y + 2, x + 12, y + 6, false);
draw_set_alpha(1);

// Legs
draw_set_color(make_color_rgb(50, 50, 120));
draw_rectangle(x - 5, y - 2, x - 1, y + 16, false);
draw_rectangle(x + 1, y - 2, x + 5, y + 16, false);

// Skirt
draw_set_color(make_color_rgb(55, 65, 160));
draw_triangle(x - 11, y - 8, x + 11, y - 8, x + 13, y + 2, false);
draw_triangle(x - 11, y - 8, x - 13, y + 2, x + 13, y + 2, false);

// Torso
draw_set_color(make_color_rgb(210, 95, 130));
draw_rectangle(x + _lean - 9, y - 36, x + _lean + 9, y - 8, false);

// Arms
draw_set_color(_skin);
if (is_kissing) {
    // Reach toward boy
    draw_line_width(x + _lean + 8, y - 28, x + _lean + 20, y - 18, 3);
} else {
    draw_line_width(x - 8, y - 28, x - 10, y - 14, 3);
    draw_line_width(x + 8, y - 28, x + 10, y - 14, 3);
}

// Head
draw_set_color(_skin);
draw_circle(x + _hx, y - 46, 10, false);

// Hair
draw_set_color(_hair);
draw_rectangle(x + _hx - 10, y - 56, x + _hx + 10, y - 46, false);
draw_rectangle(x + _hx - 12, y - 52, x + _hx - 8, y - 40, false);  // side strand

// Eyes — closed when kissing, glancing right when not
if (!is_kissing) {
    draw_set_color(c_black);
    draw_circle(x + _hx + 3, y - 47, 1.5, false);
    draw_circle(x + _hx + 6, y - 47, 1.5, false);
} else {
    draw_set_color(c_black);
    draw_line(x + _hx + 1, y - 47, x + _hx + 5, y - 48);
    draw_line(x + _hx + 5, y - 48, x + _hx + 8, y - 47);
}

// Blush when kissing
if (is_kissing) {
    draw_set_color(make_color_rgb(255, 140, 140));
    draw_set_alpha(0.5);
    draw_ellipse(x + _hx - 3, y - 50, x + _hx + 4, y - 46, false);
    draw_set_alpha(1);
}

draw_set_color(c_white);

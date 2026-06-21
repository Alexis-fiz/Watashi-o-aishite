/// oSkirtHand : Draw
var _hx = x;
var _hy = y + y_offset;

// Skin tone
draw_set_color(make_color_rgb(255, 210, 170));

if (side == -1) {
    // Left hand: palm faces right, fingers point right toward the skirt center
    // Palm
    draw_rectangle(_hx - 10, _hy - 9, _hx + 12, _hy + 9, false);
    // Thumb (points up-left)
    draw_rectangle(_hx - 17, _hy - 6, _hx - 10, _hy + 2, false);
    // Three fingers (pointing right toward skirt)
    draw_rectangle(_hx + 12, _hy - 18, _hx + 19, _hy - 10, false);
    draw_rectangle(_hx + 12, _hy - 8,  _hx + 20, _hy,      false);
    draw_rectangle(_hx + 12, _hy + 2,  _hx + 19, _hy + 10, false);
    // Knuckle shading
    draw_set_color(make_color_rgb(220, 170, 130));
    draw_line(_hx + 3,  _hy - 9, _hx + 3,  _hy + 9);
    draw_line(_hx - 3,  _hy - 9, _hx - 3,  _hy + 9);
    draw_line(_hx + 8,  _hy - 9, _hx + 8,  _hy + 9);
} else {
    // Right hand: mirror — fingers point left toward skirt center
    // Palm
    draw_set_color(make_color_rgb(255, 210, 170));
    draw_rectangle(_hx - 12, _hy - 9, _hx + 10, _hy + 9, false);
    // Thumb (points up-right)
    draw_rectangle(_hx + 10, _hy - 6, _hx + 17, _hy + 2, false);
    // Three fingers (pointing left toward skirt)
    draw_rectangle(_hx - 19, _hy - 18, _hx - 12, _hy - 10, false);
    draw_rectangle(_hx - 20, _hy - 8,  _hx - 12, _hy,      false);
    draw_rectangle(_hx - 19, _hy + 2,  _hx - 12, _hy + 10, false);
    // Knuckle shading
    draw_set_color(make_color_rgb(220, 170, 130));
    draw_line(_hx - 3,  _hy - 9, _hx - 3,  _hy + 9);
    draw_line(_hx + 3,  _hy - 9, _hx + 3,  _hy + 9);
    draw_line(_hx - 8,  _hy - 9, _hx - 8,  _hy + 9);
}

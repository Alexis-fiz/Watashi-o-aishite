/// oRhythmChibi : Draw
var _cw = 14 * (1 + squash * 0.25);
var _ch = 18 * (1 - squash * 0.25);

draw_set_color(make_color_rgb(255, 120, 180));
draw_rectangle(x - _cw, y - _ch, x + _cw, y + _ch, false);
draw_set_color(make_color_rgb(255, 220, 180));
draw_circle(x, y - _ch - 8, 10, false);
draw_set_color(c_white);
draw_rectangle(x - _cw, y - _ch, x + _cw, y + _ch, true);
draw_set_color(c_white);

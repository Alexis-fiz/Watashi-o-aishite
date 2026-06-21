/// oCheerCue : Draw
var _t     = life / max_life;            // 0..1 over lifetime
var _alpha = 1 - _t;
var _scale = 1 + _t * 0.25;             // grows slightly as it fades
var _r     = 18 * _scale;

// Per-key colour
var _col;
switch (label_text) {
    case "LEFT":  _col = make_color_rgb(80, 160, 255);  break;
    case "UP":    _col = make_color_rgb(80, 230, 130);  break;
    case "RIGHT": _col = make_color_rgb(255, 110, 70);  break;
    default:      _col = make_color_rgb(255, 220, 60);  break;
}

draw_set_alpha(_alpha);

// Background filled circle
draw_set_color(_col);
draw_circle(x, y, _r, false);

// White outline
draw_set_color(c_white);
draw_circle(x, y, _r, true);

// Key label text
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_white);
draw_text_transformed(x, y, label_text, _scale * 0.52, _scale * 0.52, 0);

draw_set_alpha(1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);

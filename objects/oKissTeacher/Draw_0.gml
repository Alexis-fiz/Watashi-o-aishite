/// oKissTeacher : Draw
// Teacher walks horizontally; during WARNING/LOOKING/TURNING head turns toward the couple (room center).

var _turn;   // 0 = facing along walk dir,  1 = fully facing couple
switch (phase) {
    case KISS_T_WALKING: _turn = 0;                       break;
    case KISS_T_WARNING: _turn = phase_timer / 20.0;      break;
    case KISS_T_LOOKING: _turn = 1;                       break;
    case KISS_T_TURNING: _turn = 1 - phase_timer / 20.0; break;
    default:             _turn = 0;
}

// Direction of couple relative to this teacher on X axis
var _look_dir = (x < room_width / 2) ? 1 : -1;
// Head x offset: 0 = no offset, drifts toward couple as _turn increases
var _hx = lerp(walk_dir * 3, _look_dir * 4, _turn);

var _skin = make_color_rgb(200, 155, 110);
var _hair = make_color_rgb(75, 50, 25);

// Leg bob only while walking
var _bob = (phase == KISS_T_WALKING || phase == KISS_T_TURNING) ? sin(degtorad(walk_cycle)) * 4 : 0;

// Shadow
draw_set_color(make_color_rgb(20, 20, 20));
draw_set_alpha(0.22);
draw_ellipse(x - 13, y + 2, x + 13, y + 6, false);
draw_set_alpha(1);

// Legs
draw_set_color(make_color_rgb(45, 45, 75));
draw_rectangle(x - 5, y - 4 + _bob,  x - 1, y + 14 + _bob,  false);
draw_rectangle(x + 1, y - 4 - _bob,  x + 5, y + 14 - _bob,  false);

// Body (formal jacket)
draw_set_color(make_color_rgb(55, 65, 50));
draw_rectangle(x - 11, y - 40, x + 11, y - 4, false);

// Collar
draw_set_color(c_white);
draw_rectangle(x - 3, y - 36, x + 3, y - 26, false);

// Head
draw_set_color(_skin);
draw_circle(x + _hx, y - 50, 11, false);

// Hair (bun style)
draw_set_color(_hair);
draw_rectangle(x + _hx - 11, y - 62, x + _hx + 11, y - 50, false);
draw_circle(x + _hx, y - 65, 7, false);

// Glasses
draw_set_color(c_black);
draw_rectangle(x + _hx - 9, y - 55, x + _hx - 3,  y - 51, true);
draw_rectangle(x + _hx + 3, y - 55, x + _hx + 9,  y - 51, true);
draw_line(x + _hx - 3, y - 53, x + _hx + 3, y - 53);

// Eyes appear as head turns toward couple (past halfway)
if (_turn > 0.5) {
    var _eye_r = lerp(0.5, 2.5, (_turn - 0.5) * 2);
    draw_set_color(make_color_rgb(130, 20, 20));
    draw_circle(x + _hx - 4, y - 53, _eye_r, false);
    draw_circle(x + _hx + 4, y - 53, _eye_r, false);

    if (phase == KISS_T_LOOKING) {
        draw_set_color(c_black);
        draw_line_width(x + _hx - 9, y - 58, x + _hx - 2, y - 56, 2);
        draw_line_width(x + _hx + 9, y - 58, x + _hx + 2, y - 56, 2);
    }
}

// WARNING "?!" bubble
if (phase == KISS_T_WARNING) {
    var _flash = ((current_time div 60) mod 2 == 0);
    draw_set_color(_flash ? make_color_rgb(255, 220, 40) : make_color_rgb(255, 150, 30));
    draw_circle(x + _hx, y - 76, 14, false);
    draw_set_color(c_black);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text(x + _hx, y - 76, "?!");
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

draw_set_color(c_white);

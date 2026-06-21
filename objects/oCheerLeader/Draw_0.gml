/// oCheerLeader : Draw
var _cx = x;
var _cy = y;

// Shoulder positions
var _lsx = _cx - 16;
var _rsx = _cx + 16;
var _sy  = _cy - 36;

// Arm end positions per pose
var _lax, _lay, _rax, _ray;
switch (pose) {
    case 1:  // LEFT — both arms extend left
        _lax = _cx - 46; _lay = _cy - 38;
        _rax = _cx - 28; _ray = _cy - 26;
        break;
    case 2:  // UP — both arms raised overhead
        _lax = _cx - 14; _lay = _cy - 72;
        _rax = _cx + 14; _ray = _cy - 72;
        break;
    case 3:  // RIGHT — both arms extend right
        _lax = _cx + 28; _lay = _cy - 26;
        _rax = _cx + 46; _ray = _cy - 38;
        break;
    default: // rest — arms at sides
        _lax = _cx - 16; _lay = _cy - 8;
        _rax = _cx + 16; _ray = _cy - 8;
        break;
}

// --- Hair (behind head) ---
draw_set_color(make_color_rgb(40, 22, 18));
draw_ellipse(_cx - 15, _cy - 80, _cx + 15, _cy - 52, false);
// Ponytail
draw_set_color(make_color_rgb(55, 30, 24));
draw_rectangle(_cx + 8, _cy - 70, _cx + 20, _cy - 44, false);

// --- Head ---
draw_set_color(make_color_rgb(255, 218, 185));
draw_ellipse(_cx - 13, _cy - 74, _cx + 13, _cy - 48, false);

// Eyes
draw_set_color(make_color_rgb(50, 30, 70));
draw_ellipse(_cx - 7,  _cy - 66, _cx - 2,  _cy - 60, false);
draw_ellipse(_cx + 2,  _cy - 66, _cx + 7,  _cy - 60, false);
// Eye highlights
draw_set_color(c_white);
draw_circle(_cx - 4, _cy - 64, 1, false);
draw_circle(_cx + 5, _cy - 64, 1, false);

// Smile
draw_set_color(make_color_rgb(200, 60, 80));
draw_ellipse(_cx - 5, _cy - 58, _cx + 5, _cy - 53, false);
// Teeth
draw_set_color(c_white);
draw_rectangle(_cx - 3, _cy - 57, _cx + 3, _cy - 54, false);

// Blush
draw_set_color(make_color_rgb(255, 160, 155));
draw_set_alpha(0.4);
draw_ellipse(_cx - 12, _cy - 56, _cx - 5,  _cy - 52, false);
draw_ellipse(_cx + 5,  _cy - 56, _cx + 12, _cy - 52, false);
draw_set_alpha(1);

// --- Arms (skin, behind body) ---
draw_set_color(make_color_rgb(255, 218, 185));
draw_line_width(_lsx, _sy, _lax, _lay, 6);
draw_line_width(_rsx, _sy, _rax, _ray, 6);

// Pom-poms
draw_set_color(pom_col);
draw_circle(_lax, _lay, 10, false);
draw_circle(_rax, _ray, 10, false);
// Pom-pom fluffy detail rings
draw_set_color(make_color_rgb(255, 140, 165));
draw_circle(_lax, _lay, 10, true);
draw_circle(_rax, _ray, 10, true);
draw_set_color(make_color_rgb(255, 200, 210));
draw_circle(_lax, _lay, 6, true);
draw_circle(_rax, _ray, 6, true);

// --- Neck ---
draw_set_color(make_color_rgb(255, 218, 185));
draw_rectangle(_cx - 5, _cy - 48, _cx + 5, _cy - 38, false);

// --- Cheer top (white with red band) ---
draw_set_color(c_white);
draw_rectangle(_cx - 14, _cy - 48, _cx + 14, _cy - 12, false);
draw_set_color(make_color_rgb(210, 25, 55));
draw_rectangle(_cx - 14, _cy - 48, _cx + 14, _cy - 40, false);  // top stripe
draw_rectangle(_cx - 14, _cy - 20, _cx + 14, _cy - 16, false);  // bottom stripe

// Star emblem
draw_set_color(make_color_rgb(255, 220, 50));
draw_circle(_cx, _cy - 30, 5, false);

// --- Cheer skirt (red with white pleats) ---
draw_set_color(make_color_rgb(210, 25, 55));
draw_rectangle(_cx - 20, _cy - 12, _cx + 20, _cy + 12, false);
// Pleat triangles (white)
draw_set_color(c_white);
draw_triangle(_cx - 18, _cy - 12, _cx - 10, _cy + 12, _cx - 2, _cy - 12, false);
draw_triangle(_cx + 2,  _cy - 12, _cx + 10, _cy + 12, _cx + 18, _cy - 12, false);

// --- Legs ---
draw_set_color(make_color_rgb(255, 218, 185));
draw_rectangle(_cx - 11, _cy + 12, _cx - 3,  _cy + 40, false);
draw_rectangle(_cx + 3,  _cy + 12, _cx + 11, _cy + 40, false);

// --- Sneakers ---
draw_set_color(c_white);
draw_rectangle(_cx - 13, _cy + 40, _cx - 1,  _cy + 48, false);
draw_rectangle(_cx + 1,  _cy + 40, _cx + 13, _cy + 48, false);
draw_set_color(make_color_rgb(210, 25, 55));
draw_rectangle(_cx - 13, _cy + 40, _cx - 1,  _cy + 43, false);
draw_rectangle(_cx + 1,  _cy + 40, _cx + 13, _cy + 43, false);

/// oCafeteriaGirl : Draw
// Three visual variants based on tilt_state: 0=safe, 1=wobble, 2=critical

var tray_ang = tilt * 0.4;   // tray tilt in degrees (max ±40 visual)
var lean     = tilt * 0.04;  // subtle body lean tracking the tilt

// Uniform color shifts with danger
var body_col;
switch (tilt_state) {
    case 0: body_col = make_color_rgb(210, 95,  130); break;  // calm pink
    case 1: body_col = make_color_rgb(235, 185, 50);  break;  // worried yellow
    case 2: body_col = make_color_rgb(215, 55,  55);  break;  // critical red
}

var skin_col = make_color_rgb(255, 210, 170);
var hair_col = make_color_rgb(50, 25, 5);

// Legs
draw_set_color(skin_col);
draw_rectangle(x - 6,       y - 4, x - 2, y + 12, false);
draw_rectangle(x + 2,       y - 4, x + 6, y + 12, false);

// Skirt (navy)
draw_set_color(make_color_rgb(55, 65, 160));
draw_triangle(x - 13 + lean, y - 12, x + 13 + lean, y - 12, x + 15 + lean, y, false);
draw_triangle(x - 13 + lean, y - 12, x - 15 + lean, y,      x + 15 + lean, y, false);

// Torso / uniform top
draw_set_color(body_col);
draw_rectangle(x - 9 + lean, y - 36, x + 9 + lean, y - 10, false);

// Head
draw_set_color(skin_col);
draw_circle(x + lean, y - 47, 11, false);

// Hair
draw_set_color(hair_col);
draw_rectangle(x - 11 + lean, y - 58, x + 11 + lean, y - 47, false);
draw_circle(x - 13 + lean, y - 52, 5, false);   // left pigtail
draw_circle(x + 13 + lean, y - 52, 5, false);   // right pigtail

// Eyes — bigger and rounder at higher danger
draw_set_color(c_black);
var eye_r = 1.5 + tilt_state * 0.8;
draw_circle(x - 4 + lean, y - 48, eye_r, false);
draw_circle(x + 4 + lean, y - 48, eye_r, false);

// Arm span widens as panic increases
var span   = 18 + tilt_state * 8;
var hand_y = y - 32;

// Left and right hand positions follow tray angle
var lx = x + lean - span;
var ly = hand_y - span * sin(degtorad(-tray_ang));
var rx = x + lean + span;
var ry = hand_y + span * sin(degtorad(tray_ang));

// Arms
draw_set_color(skin_col);
draw_line_width(x - 7 + lean, y - 28, lx, ly, 3);
draw_line_width(x + 7 + lean, y - 28, rx, ry, 3);

// Tray
draw_set_color(make_color_rgb(150, 100, 50));
draw_line_width(lx, ly, rx, ry, 5);

// Food on the tray — positioned at tray midpoint
var mx = (lx + rx) / 2;
var my = (ly + ry) / 2;

// Rice bowl (white circle)
draw_set_color(c_white);
draw_circle(mx - 6, my - 5, 5, false);
draw_set_color(make_color_rgb(200, 200, 200));
draw_circle(mx - 6, my - 5, 5, true);

// Drink cup (small orange rectangle)
draw_set_color(make_color_rgb(255, 110, 40));
draw_rectangle(mx + 4, my - 9, mx + 10, my - 2, false);

// Chopsticks on bowl
draw_set_color(make_color_rgb(160, 80, 20));
draw_line(mx - 9, my - 9, mx - 3, my - 11);
draw_line(mx - 7, my - 9, mx - 1, my - 11);

draw_set_color(c_white);

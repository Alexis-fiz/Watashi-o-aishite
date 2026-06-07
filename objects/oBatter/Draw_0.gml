/// oBatter : Draw
var w = 24;
var h = 40;

// Body
draw_set_color(is_swinging ? c_yellow : c_blue);
draw_rectangle(x - w, y - h, x + w, y, false);

// Head
draw_set_color(c_orange);
draw_circle(x, y - h - 12, 12, false);

// Bat — rotates outward on swing
var bat_angle = is_swinging ? -40 : 80;
var bat_len   = 36;
var bat_x2    = x + lengthdir_x(bat_len, bat_angle);
var bat_y2    = (y - h * 0.5) + lengthdir_y(bat_len, bat_angle);
draw_set_color(c_maroon);
draw_line_width(x + (is_swinging ? w : -w), y - h * 0.5, bat_x2, bat_y2, 4);

draw_set_color(c_white);
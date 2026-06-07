/// oMG_Rhythm : Draw
// Background and hit zone only — child objects draw themselves.

draw_set_color(make_color_rgb(24, 20, 40));
draw_rectangle(0, 0, room_width, room_height, false);

var _top    = lane_y[0] - 24;
var _bottom = lane_y[lane_count - 1] + 24;

draw_set_alpha(0.25);
draw_set_color(c_yellow);
draw_rectangle(hit_x - hit_window, _top, hit_x + hit_window, _bottom, false);
draw_set_alpha(1);
draw_set_color(c_yellow);
draw_line_width(hit_x, _top, hit_x, _bottom, 2);

draw_set_color(c_white);
draw_set_alpha(1);

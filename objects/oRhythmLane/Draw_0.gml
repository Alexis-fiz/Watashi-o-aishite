/// oRhythmLane : Draw
var _active = instance_exists(chibi_ref) && (chibi_ref.lane == lane_index);

draw_set_color(make_color_rgb(80, 70, 110));
draw_line_width(hit_x, y, string_end_x, y, 3);

draw_set_color(_active ? c_white : make_color_rgb(120, 110, 150));
draw_circle(hit_x, y, 6, true);

draw_set_color(c_white);

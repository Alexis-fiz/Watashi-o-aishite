draw_set_color(c_red);

for (var i = 0; i < global.lane_count; i++) {
	draw_text(0, global.lane_y[i], i)
    draw_line(0, global.lane_y[i], room_width, global.lane_y[i]);
}

draw_line(0, room_height - 272, room_width,  room_height - 272);
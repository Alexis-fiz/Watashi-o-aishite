/// @description 
if (type == TRANS_TYPE.SLIDE) {
	draw_set_color(c_black);
	draw_rectangle(0, 0, width, percent * heightHalf, false);
	draw_rectangle(0, height, width, height - percent * heightHalf, false);
} else if (type == TRANS_TYPE.FADE) {
	draw_set_alpha(percent);
	draw_set_color(c_black);
	draw_rectangle(0, 0, width, height, false);
	draw_set_alpha(1);
} else {
	show_debug_message("[TRANSITION] Unimplemented TRANS_TYPE: " + string(type));
}




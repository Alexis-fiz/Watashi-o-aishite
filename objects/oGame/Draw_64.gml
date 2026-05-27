draw_set_color(c_red);

for (var i = 0; i < global.lane_count; i++) {
	draw_text(0, global.lane_y[i], i)
    draw_line(0, global.lane_y[i], room_width, global.lane_y[i]);
}

// --- Center text (display resolution) ---

draw_set_halign(fa_center);
draw_set_valign(fa_middle);


// debug info (top-left)
draw_text(100, 20,
    "Display: " + string(display_get_width()) + " x " + string(display_get_height()) +
    "\nGUI: " + string(display_get_gui_width()) + " x " + string(display_get_gui_height())
);
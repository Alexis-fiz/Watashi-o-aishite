draw_sprite(sShadow, 0, x, y);
draw_self();

if (global.debug_mode) {
    draw_set_color(c_yellow);
    draw_line(home_x - wander_radius, y, home_x + wander_radius, y);
    draw_set_color(c_blue);
    draw_circle(home_x, y, 3, false);
    draw_set_color(c_red);
    draw_circle(target_x, y, 3, false);
    draw_set_color(c_green);
    draw_line(x, y, target_x, y);
}

if (joined) {
	image_blend = c_red;
} else {
	image_blend = c_white;
}

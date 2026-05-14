// Draw sprite normally first
draw_sprite(sShadow,0,x,y)
draw_self();

// 1. Wander radius line
draw_set_color(c_yellow);
draw_line(home_x - wander_radius, y, home_x + wander_radius, y);

// 2. Home position marker
draw_set_color(c_blue);
draw_circle(home_x, y, 3, false);

// 3. Target position marker
draw_set_color(c_red);
draw_circle(target_x, y, 3, false);

// 4. Path line (current movement direction)
draw_set_color(c_green);
draw_line(x, y, target_x, y);

if (alerted) {
	image_blend = c_red;
} else {
	image_blend = c_white;
}
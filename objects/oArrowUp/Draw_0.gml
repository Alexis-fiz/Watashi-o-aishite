// Draw the button normally
draw_self();

// DEBUG: draw interaction radius
draw_set_alpha(0.25);
draw_set_color(c_green);
//draw_circle(x, y, show_radius, false);
draw_set_color(c_red);
//draw_circle(x, y, hide_radius, false);
draw_set_alpha(1);
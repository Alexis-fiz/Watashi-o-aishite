/// Draw Event

// Beam effect from source to target
draw_set_color(c_aqua);
draw_set_alpha(0.7);
draw_set_line_width(8);
draw_line(source_x, source_y, target_x, target_y);
draw_circle(target_x, target_y, 8, false);
draw_set_line_width(1);
draw_set_alpha(1);
draw_set_color(c_white);

// Lifetime control
life -= 1;
if (life <= 0) {
    instance_destroy();
}

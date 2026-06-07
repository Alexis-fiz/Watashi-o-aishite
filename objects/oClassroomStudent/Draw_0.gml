/// oClassroomStudent : Draw
var leg_bob = sin(degtorad(walk_cycle)) * 5;

// Shadow
draw_set_color(make_color_rgb(20, 20, 20));
draw_set_alpha(0.22);
draw_ellipse(x - 12, y + 1, x + 12, y + 5, false);
draw_set_alpha(1);

// Legs (alternate bob while walking)
draw_set_color(make_color_rgb(50, 50, 120));
draw_rectangle(x - 5, y - 4 + leg_bob,  x - 1, y + 14 + leg_bob,  false);
draw_rectangle(x + 1, y - 4 - leg_bob,  x + 5, y + 14 - leg_bob,  false);

// Skirt
draw_set_color(make_color_rgb(55, 65, 160));
draw_triangle(x - 11, y - 8, x + 11, y - 8, x + 13, y + 2, false);
draw_triangle(x - 11, y - 8, x - 13, y + 2, x + 13, y + 2, false);

// Torso / school uniform top
draw_set_color(make_color_rgb(210, 95, 130));
draw_rectangle(x - 9, y - 36, x + 9, y - 8, false);

// Head
draw_set_color(make_color_rgb(255, 210, 170));
draw_circle(x, y - 46, 10, false);

// Hair
draw_set_color(make_color_rgb(50, 25, 5));
draw_rectangle(x - 10, y - 56, x + 10, y - 46, false);

// Eyes — glance sideways toward classmate (always looking right)
draw_set_color(c_black);
draw_circle(x + 2, y - 47, 1.5, false);
draw_circle(x + 5, y - 47, 1.5, false);

// Paper note held in hand when moving
if (is_moving) {
    var nx = x + facing_dir * 13;
    var ny = y - 26;
    // Note paper (folded white square)
    draw_set_color(make_color_rgb(255, 255, 220));
    draw_rectangle(nx - 5, ny - 6, nx + 5, ny + 4, false);
    // Fold crease
    draw_set_color(make_color_rgb(200, 200, 160));
    draw_line(nx - 5, ny - 6, nx,     ny - 1);
    draw_line(nx,     ny - 1, nx + 5, ny - 6);
    // Arm reaching forward
    draw_set_color(make_color_rgb(255, 210, 170));
    draw_line_width(x + facing_dir * 7, y - 28, nx, ny, 3);
} else {
    // Idle: arm at side
    draw_set_color(make_color_rgb(255, 210, 170));
    draw_line_width(x - 8, y - 28, x - 10, y - 14, 3);
    draw_line_width(x + 8, y - 28, x + 10, y - 14, 3);
}

draw_set_color(c_white);

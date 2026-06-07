/// oCafeteriaStudent : Draw
// Simple student NPC walking across the cafeteria

// Flashes yellow briefly after bumping the girl
var body_col = has_hit ? make_color_rgb(255, 220, 80) : make_color_rgb(100, 130, 200);
var skin_col = make_color_rgb(255, 210, 170);
var hair_col = make_color_rgb(35, 20, 5);

// Walk lean: body tilts slightly in movement direction
var lean = move_dir * 2;

// Legs (alternating via wobble)
draw_set_color(skin_col);
var leg_bob = sin(degtorad(wobble_t)) * 3;
draw_rectangle(x - 5 + lean, y - 4 + leg_bob,  x - 1 + lean, y + 10 + leg_bob,  false);
draw_rectangle(x + 1 + lean, y - 4 - leg_bob,  x + 5 + lean, y + 10 - leg_bob,  false);

// Body
draw_set_color(body_col);
draw_rectangle(x - 9 + lean, y - 34, x + 9 + lean, y - 6, false);

// Head
draw_set_color(skin_col);
draw_circle(x + lean, y - 44, 10, false);

// Hair
draw_set_color(hair_col);
draw_rectangle(x - 10 + lean, y - 54, x + 10 + lean, y - 44, false);

// Simple arm swing
var arm_swing = sin(degtorad(wobble_t)) * 10;
draw_set_color(skin_col);
draw_line_width(x - 8 + lean, y - 28, x - 14 + lean + arm_swing,  y - 18, 3);
draw_line_width(x + 8 + lean, y - 28, x + 14 + lean - arm_swing,  y - 18, 3);

draw_set_color(c_white);

/// oClassroomClassmate : Draw
// Friend sitting at a desk, excitedly waiting for the note

var bob     = sin(degtorad(current_time * 0.18)) * 2;  // gentle idle bounce
var wave    = sin(degtorad(current_time * 0.28)) * 16;  // arm beckoning wave

// Shadow
draw_set_color(make_color_rgb(20, 20, 20));
draw_set_alpha(0.2);
draw_ellipse(x - 11, y + 1, x + 11, y + 5, false);
draw_set_alpha(1);

// Legs
draw_set_color(make_color_rgb(50, 50, 120));
draw_rectangle(x - 5, y - 2, x - 1, y + 12, false);
draw_rectangle(x + 1, y - 2, x + 5, y + 12, false);

// Body (different uniform color — green to distinguish from player)
draw_set_color(make_color_rgb(100, 185, 120));
draw_rectangle(x - 9, y + bob - 34, x + 9, y + bob - 6, false);

// Head
draw_set_color(make_color_rgb(255, 210, 170));
draw_circle(x, y + bob - 44, 10, false);

// Hair (auburn, different from player)
draw_set_color(make_color_rgb(160, 75, 10));
draw_rectangle(x - 10, y + bob - 54, x + 10, y + bob - 44, false);
// Side braid detail
draw_circle(x - 12, y + bob - 48, 4, false);

// Eyes — hopeful, wide
draw_set_color(c_black);
draw_circle(x - 3, y + bob - 45, 2, false);
draw_circle(x + 3, y + bob - 45, 2, false);
// White highlight dot
draw_set_color(c_white);
draw_circle(x - 2, y + bob - 46, 0.8, false);
draw_circle(x + 4, y + bob - 46, 0.8, false);

// Beckoning arm (waves toward player)
draw_set_color(make_color_rgb(255, 210, 170));
draw_line_width(x - 9, y + bob - 26, x - 18, y + bob - 34 + wave, 3);
// Other arm at side / on desk
draw_line_width(x + 9, y + bob - 26, x + 12, y + bob - 14, 3);

// Small "!" reaction above head to show they're waiting
var pulse = ((current_time div 300) mod 2 == 0);
if (pulse) {
    draw_set_color(make_color_rgb(100, 200, 255));
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text(x, y + bob - 66, "!");
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

draw_set_color(c_white);

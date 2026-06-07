/// oClassroomTeacher : Draw
// Teacher stands at front-center, turns to face students (downward in room space).
// phase 0 = facing board (away)  — back of head visible
// phase 1 = WARNING              — head mid-turn, "?!" bubble
// phase 2 = LOOKING AT students  — full face visible, stern eyes
// phase 3 = turning back         — head mid-turn back

// turn: 0 = fully away, 1 = fully facing students
var turn;
switch (phase) {
    case 0:  turn = 0;           break;   // AWAY
    case 1:  turn = phase_t;     break;   // WARNING — head rotating toward class
    case 2:  turn = 1;           break;   // LOOKING
    case 3:  turn = 1 - phase_t; break;   // TURNING BACK
    default: turn = 0;
}

var skin_col = make_color_rgb(210, 165, 130);
var hair_col = make_color_rgb(65, 55, 55);

// Body (formal dark blazer)
draw_set_color(make_color_rgb(55, 45, 100));
draw_rectangle(x - 14, y - 42, x + 14, y + 6, false);

// Collar / shirt detail
draw_set_color(c_white);
draw_rectangle(x - 4, y - 38, x + 4, y - 26, false);

// Arms — chalk hand faces board when AWAY, points at class when LOOKING
draw_set_color(skin_col);
var arm_dir = (turn < 0.5) ? -1 : 1;  // points left (toward board) or right (toward class)
draw_line_width(x - 12, y - 28, x - 20 + arm_dir * 14, y - 16, 3);
draw_line_width(x + 12, y - 28, x + 20 + arm_dir * 14, y - 16, 3);

// Chalk / pointer (small line extending from hand)
if (turn < 0.5) {
    draw_set_color(c_white);
    draw_line_width(x - 20, y - 16, x - 32, y - 20, 2);  // pointing at board
}

// Head
draw_set_color(skin_col);
draw_circle(x, y - 52, 13, false);

// Hair — severe bun
draw_set_color(hair_col);
draw_rectangle(x - 13, y - 66, x + 13, y - 52, false);  // flat top
draw_circle(x, y - 69, 8, false);                        // bun

// Glasses (always visible as a detail)
draw_set_color(c_black);
draw_rectangle(x - 11, y - 57, x - 4,  y - 53, true);   // left lens
draw_rectangle(x + 4,  y - 57, x + 11, y - 53, true);   // right lens
draw_line(x - 4, y - 55, x + 4, y - 55);                 // bridge

// Eyes — appear as turn progresses past 0.5 (half-profile threshold)
if (turn > 0.5) {
    var eye_size = lerp(0.5, 2.5, (turn - 0.5) * 2);  // eyes grow as head faces forward
    draw_set_color(make_color_rgb(160, 20, 20));        // stern red-brown irises
    draw_circle(x - 5, y - 55, eye_size, false);
    draw_circle(x + 5, y - 55, eye_size, false);

    // Angry V-brows when fully watching
    if (phase == 2) {
        draw_set_color(c_black);
        draw_line_width(x - 10, y - 60, x - 3, y - 58, 2);
        draw_line_width(x + 10, y - 60, x + 3, y - 58, 2);
    }
}

// WARNING "?!" speech bubble — tight window, highly visible
if (phase == 1) {
    // Pulsing yellow circle
    var flash = ((current_time div 60) mod 2 == 0);
    draw_set_color(flash ? make_color_rgb(255, 220, 40) : make_color_rgb(255, 150, 30));
    draw_circle(x, y - 88, 14, false);
    draw_set_color(c_black);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text(x, y - 88, "?!");
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}

draw_set_color(c_white);

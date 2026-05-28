/// oMG_Baseball : Draw_64
/// Draw UI and debug info (640x360 GUI layer)

var gui_width = 640;
var gui_height = 360;

draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_white);

// Title
draw_text(gui_width div 2, 30, title_text);

// Instructions
draw_set_color(c_gray);
draw_text(gui_width div 2, 50, instruction_text);
draw_text(gui_width div 2, 65, "Use LEFT/RIGHT arrows to move");
draw_set_color(c_white);

// Player (larger rectangle for visibility)
draw_set_color(c_blue);
draw_rectangle(player_x - 25, player_y - 15, player_x + 25, player_y + 15, false);
draw_text(player_x, player_y, "PLAYER");
draw_set_color(c_white);

// Ball (larger circle for visibility)
draw_set_color(c_red);
draw_circle(ball_x, ball_y, 12, false);
draw_text(ball_x, ball_y, "BALL");
draw_set_color(c_white);

// Catch zone indicator
draw_set_color(c_lime);
draw_circle(player_x, player_y, 80, true);
draw_set_color(c_white);

// Time remaining
var time_remaining = max(0, time_limit - elapsed_time);
var time_seconds = time_remaining / 60;
draw_set_halign(fa_right);
draw_text(gui_width - 20, 20, "TIME: " + string_format(time_seconds, 3, 1) + "s");

// State display for debugging
draw_set_halign(fa_left);
draw_set_color(c_gray);
draw_text(10, 10, "STATE: " + string(state));
draw_text(10, 25, "ELAPSED: " + string(elapsed_time) + "/" + string(time_limit));
draw_set_color(c_white);

// Result text (when game ends)
if (state == MG_BaseballState.RESOLVE) {
    draw_set_color(c_yellow);
    draw_set_halign(fa_center);
    draw_text(gui_width div 2, gui_height div 2, result_text);
    draw_text(gui_width div 2, gui_height div 2 + 40, "(Returning in 1 second)");
}

draw_set_halign(fa_left);
draw_set_color(c_white);


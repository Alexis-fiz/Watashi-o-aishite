/// oMG_Baseball : Draw GUI
// HUD overlay only — ball and batter draw themselves in room space

var gw = display_get_gui_width();
var gh = display_get_gui_height();

draw_set_halign(fa_center);
draw_set_valign(fa_top);
draw_set_color(c_white);

// Title
draw_text(gw div 2, 20, title_text);

// Instructions (hidden once ball is in play)
if (state == MG_BaseballState.WAIT_FOR_THROW) {
    draw_set_color(c_gray);
    draw_text(gw div 2, 40, instruction_text);
    draw_set_color(c_white);
}

// Timer countdown
var time_remaining = max(0, time_limit - elapsed_time);
draw_set_halign(fa_right);
draw_text(gw - 16, 20, string_format(time_remaining / 60, 1, 1) + "s");

// Debug overlay
if (global.debug_mode) {
    draw_set_halign(fa_left);
    draw_set_color(c_aqua);
    draw_text(8, 8, "STATE: " + string(state));
    draw_text(8, 22, "ELAPSED: " + string(elapsed_time));
    if (instance_exists(ball_ref) && instance_exists(batter_ref)) {
        var dist = point_distance(ball_ref.x, ball_ref.y, batter_ref.x, batter_ref.y);
        draw_text(8, 36, "DIST: " + string(floor(dist)) + " / " + string(swing_radius));
    }
    draw_set_color(c_white);
}

// Result overlay
if (state == MG_BaseballState.RESOLVE) {
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(result.success ? c_lime : c_red);
    draw_text(gw div 2, gh div 2, result_text);
    draw_set_color(c_white);
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);

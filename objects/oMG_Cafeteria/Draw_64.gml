/// oMG_Cafeteria : Draw GUI
var gw = display_get_gui_width();
var gh = display_get_gui_height();

draw_set_halign(fa_center);
draw_set_valign(fa_top);
draw_set_color(c_white);

// Title
draw_text(gw div 2, 20, title_text);

// Instruction shown during countdown only
if (state == MG_CafeteriaState.COUNTDOWN) {
    draw_set_color(c_gray);
    draw_text(gw div 2, 40, "LEFT / RIGHT to dodge and balance!");
    draw_set_color(c_white);
}

// Survival timer bar (bottom of screen)
if (state == MG_CafeteriaState.PLAYING) {
    var progress = clamp(timer / time_limit, 0, 1);
    var bar_w    = 200;
    var bar_x    = gw div 2 - bar_w div 2;
    var bar_y    = gh - 30;
    draw_set_color(c_dkgray);
    draw_rectangle(bar_x, bar_y, bar_x + bar_w, bar_y + 10, false);
    draw_set_color(c_lime);
    draw_rectangle(bar_x, bar_y, bar_x + floor(bar_w * progress), bar_y + 10, false);
    draw_set_color(c_white);
}

// Balance meter — shows tray tilt state
if (instance_exists(girl_ref) && state != MG_CafeteriaState.RESOLVE) {
    var bm_w      = 120;
    var bm_x      = gw div 2 - bm_w div 2;
    var bm_y      = gh - 52;
    var norm_tilt = clamp(girl_ref.tilt / 100, -1, 1);
    var abs_tilt  = abs(girl_ref.tilt);

    // Background track
    draw_set_color(c_dkgray);
    draw_rectangle(bm_x, bm_y, bm_x + bm_w, bm_y + 8, false);

    // Fill color changes with danger level
    var tilt_col;
    if      (abs_tilt < 40) tilt_col = c_lime;
    else if (abs_tilt < 70) tilt_col = c_yellow;
    else                    tilt_col = c_red;

    // Fill from center toward tilt direction
    var cx      = bm_x + bm_w div 2;
    var fill_w  = floor((bm_w / 2) * abs(norm_tilt));
    draw_set_color(tilt_col);
    if (norm_tilt >= 0) {
        draw_rectangle(cx, bm_y, cx + fill_w, bm_y + 8, false);
    } else {
        draw_rectangle(cx - fill_w, bm_y, cx, bm_y + 8, false);
    }

    // Center tick
    draw_set_color(c_white);
    draw_line(cx, bm_y - 2, cx, bm_y + 10);
}

// Debug overlay
if (global.debug_mode) {
    draw_set_halign(fa_left);
    draw_set_color(c_aqua);
    draw_text(8, 8,  "STATE: "   + string(state));
    draw_text(8, 22, "TIMER: "   + string(timer));
    draw_text(8, 36, "SPAWN_I: " + string(spawn_interval));
    if (instance_exists(girl_ref)) {
        draw_text(8, 50, "TILT: "    + string(floor(girl_ref.tilt)));
        draw_text(8, 64, "TILT_V: "  + string(floor(girl_ref.tilt_vel * 10) / 10));
        draw_text(8, 78, "VEL_X: "   + string(floor(girl_ref.velocity_x * 10) / 10));
    }
    draw_set_color(c_white);
}

// Result overlay
if (state == MG_CafeteriaState.RESOLVE) {
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(result.success ? c_lime : c_red);
    draw_text(gw div 2, gh div 2, result_text);
    draw_set_color(c_white);
    draw_set_valign(fa_top);
}

draw_set_halign(fa_left);

/// oMG_Skirt : Draw GUI
var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

draw_set_halign(fa_center);
draw_set_valign(fa_top);
draw_set_color(c_white);

// Title
draw_text(_gw div 2, 8, title_text);

// Countdown hint
if (state == MG_SkirtState.COUNTDOWN) {
    draw_set_color(make_color_rgb(200, 180, 255));
    draw_text(_gw div 2, 28, "Click at the right moment!");
    draw_set_color(c_white);
}

// Timing scroll bar (right edge, vertical, fills from bottom)
if (state == MG_SkirtState.PLAYING || state == MG_SkirtState.RESOLVE) {
    var _bar_x   = _gw - 38;
    var _bar_top = 50;
    var _bar_bot = _gh - 30;
    var _bar_h   = _bar_bot - _bar_top;
    var _bar_w   = 18;
    var _fill_h  = floor(_bar_h * timing_bar);

    // Background track
    draw_set_color(make_color_rgb(40, 40, 40));
    draw_rectangle(_bar_x, _bar_top, _bar_x + _bar_w, _bar_bot, false);

    // Filled portion — colour shifts: red → yellow → green as bar climbs
    var _col;
    if (timing_bar >= SKIRT_HIT_THRESHOLD) {
        _col = c_lime;
    } else if (timing_bar >= 0.5) {
        _col = c_yellow;
    } else {
        _col = c_red;
    }
    draw_set_color(_col);
    if (_fill_h > 0) {
        draw_rectangle(_bar_x, _bar_bot - _fill_h, _bar_x + _bar_w, _bar_bot, false);
    }

    // Win-zone threshold marker line
    draw_set_color(c_white);
    var _marker_y = _bar_bot - floor(_bar_h * SKIRT_HIT_THRESHOLD);
    draw_line(_bar_x - 5, _marker_y, _bar_x + _bar_w + 5, _marker_y);

    // Bar label
    draw_set_halign(fa_center);
    draw_set_color(make_color_rgb(200, 200, 200));
    draw_text(_bar_x + _bar_w div 2, _bar_top - 14, "TIMING");
    draw_set_color(c_white);

    // Speed warning when getting fast
    if (state == MG_SkirtState.PLAYING && hand_speed > 0.09) {
        draw_set_halign(fa_center);
        draw_set_color(make_color_rgb(255, 80, 80));
        draw_text(_gw div 2, 28, "HURRY!");
        draw_set_color(c_white);
    }
}

// Debug overlay
if (global.debug_mode) {
    draw_set_halign(fa_left);
    draw_set_color(c_aqua);
    draw_text(8, 8,  "STATE:   " + string(state));
    draw_text(8, 22, "BAR:     " + string(timing_bar));
    draw_text(8, 36, "SPEED:   " + string(hand_speed));
    draw_text(8, 50, "ELAPSED: " + string(elapsed_time));
    draw_set_color(c_white);
}

// Result overlay
if (state == MG_SkirtState.RESOLVE) {
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(result.success ? make_color_rgb(255, 160, 220) : c_red);
    draw_text(_gw div 2, _gh div 2, result_text);
    draw_set_color(c_white);
    draw_set_valign(fa_top);
}

draw_set_halign(fa_left);

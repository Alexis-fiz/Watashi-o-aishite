/// oMG_Kiss : Draw GUI
var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

draw_set_halign(fa_center);
draw_set_valign(fa_top);
draw_set_color(c_white);

// Title
draw_text(_gw div 2, 20, title_text);

// Countdown instruction
if (state == MG_KissState.COUNTDOWN) {
    draw_set_color(c_gray);
    draw_text(_gw div 2, 40, "Hold [LEFT CLICK] to kiss!   Let go when teachers look!");
    draw_set_color(c_white);
}

// HUD during gameplay
if (state == MG_KissState.PLAYING) {
    // Scan teacher states for cue label
    var _any_looking = false;
    var _any_warning = false;
    for (var _i = 0; _i < array_length(teacher_refs); _i++) {
        if (instance_exists(teacher_refs[_i])) {
            if (teacher_refs[_i].phase == KISS_T_LOOKING) _any_looking = true;
            if (teacher_refs[_i].phase == KISS_T_WARNING) _any_warning = true;
        }
    }

    // State cue label
    if (_any_looking) {
        draw_set_color(c_red);
        draw_text(_gw div 2, 40, "FREEZE!");
    } else if (_any_warning) {
        draw_set_color(c_yellow);
        draw_text(_gw div 2, 40, "CAREFUL!");
    } else {
        draw_set_color(c_lime);
        draw_text(_gw div 2, 40, "KISS!");
    }
    draw_set_color(c_white);

    // Kiss progress bar
    var _bar_w = 200;
    var _bar_x = _gw div 2 - _bar_w div 2;
    var _bar_y = _gh - 28;
    var _prog  = clamp(kiss_progress / kiss_required, 0, 1);

    draw_set_color(c_dkgray);
    draw_rectangle(_bar_x, _bar_y, _bar_x + _bar_w, _bar_y + 10, false);

    var _bar_col = is_kissing ? make_color_rgb(255, 100, 180) : make_color_rgb(180, 60, 120);
    draw_set_color(_bar_col);
    draw_rectangle(_bar_x, _bar_y, _bar_x + floor(_bar_w * _prog), _bar_y + 10, false);

    draw_set_color(c_white);
    draw_text(_gw div 2, _bar_y - 14, "Kiss meter");

    // Floating hearts above couple when kissing
    if (is_kissing) {
        var _hx = _gw div 2;
        var _hy = _gh div 2 - 60;
        var _pulse = 0.8 + sin(elapsed_time * 0.15) * 0.2;
        draw_set_color(make_color_rgb(255, 100, 150));
        draw_set_alpha(0.9);
        draw_text_transformed(_hx, _hy, "<3", _pulse, _pulse, 0);
        draw_set_alpha(1);
        draw_set_color(c_white);
    }
}

// Debug overlay
if (global.debug_mode) {
    draw_set_halign(fa_left);
    draw_set_color(c_aqua);
    draw_text(8, 8,  "STATE: "    + string(state));
    draw_text(8, 22, "KISSING: "  + string(is_kissing));
    draw_text(8, 36, "PROGRESS: " + string(kiss_progress) + "/" + string(kiss_required));
    draw_text(8, 50, "ELAPSED: "  + string(elapsed_time));
    for (var _i = 0; _i < array_length(teacher_refs); _i++) {
        if (instance_exists(teacher_refs[_i])) {
            draw_text(8, 64 + _i * 14, "T" + string(_i) + " phase=" + string(teacher_refs[_i].phase));
        }
    }
    draw_set_color(c_white);
}

// Result overlay
if (state == MG_KissState.RESOLVE) {
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(result.success ? make_color_rgb(255, 100, 180) : c_red);
    draw_text(_gw div 2, _gh div 2, result_text);
    draw_set_color(c_white);
    draw_set_valign(fa_top);
}

draw_set_halign(fa_left);

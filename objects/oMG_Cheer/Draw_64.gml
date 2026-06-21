/// oMG_Cheer : Draw GUI
var _gw = display_get_gui_width();
var _gh = display_get_gui_height();

draw_set_halign(fa_center);
draw_set_valign(fa_top);
draw_set_color(c_white);

// Title
draw_text(_gw div 2, 8, title_text);

// Phase label
switch (state) {
    case MG_CheerState.COUNTDOWN:
        draw_set_color(make_color_rgb(200, 220, 255));
        draw_text(_gw div 2, 28, "Watch the captain's moves!");
        break;

    case MG_CheerState.WATCH:
        draw_set_color(make_color_rgb(255, 240, 80));
        draw_text(_gw div 2, 28, "WATCH!");
        break;

    case MG_CheerState.PAUSE:
        var _cnt = ceil((CHEER_PAUSE_DUR - pause_timer) / 60);
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_set_color(make_color_rgb(100, 255, 200));
        draw_text(_gw div 2, _gh / 2 - 22, "YOUR TURN!");
        draw_set_color(c_white);
        if (_cnt > 0) draw_text(_gw div 2, _gh / 2 + 8, string(_cnt) + "...");
        draw_set_valign(fa_top);
        break;

    case MG_CheerState.PERFORM:
        draw_set_color(make_color_rgb(100, 255, 120));
        draw_text(_gw div 2, 28, "GO!");
        draw_set_color(c_white);
        break;
}

// Sequence HUD (PERFORM phase only) — 3 button boxes at the bottom
if (state == MG_CheerState.PERFORM) {
    var _bw   = 50;
    var _bh   = 26;
    var _gap  = 10;
    var _by   = _gh - 38;
    var _bx0  = _gw / 2 - (_bw * 3 + _gap * 2) / 2;

    // Next unhit cue index
    var _next = -1;
    for (var _i = 0; _i < 3; _i++) {
        if (!cue_hit[_i]) { _next = _i; break; }
    }

    for (var _i = 0; _i < 3; _i++) {
        var _bx = _bx0 + _i * (_bw + _gap);
        var _lbl = key_label(cue_keys[_i]);

        if (cue_hit[_i]) {
            // Done — green dimmed
            draw_set_color(make_color_rgb(40, 130, 40));
            draw_rectangle(_bx, _by, _bx + _bw, _by + _bh, false);
            draw_set_color(make_color_rgb(80, 210, 80));
            draw_rectangle(_bx, _by, _bx + _bw, _by + _bh, true);
            draw_set_color(make_color_rgb(80, 210, 80));
        } else if (_i == _next) {
            // Active — bright pulsing yellow
            var _pulse_a = 0.75 + sin(elapsed_time * 0.22) * 0.25;
            draw_set_alpha(_pulse_a);
            draw_set_color(make_color_rgb(255, 220, 50));
            draw_rectangle(_bx, _by, _bx + _bw, _by + _bh, false);
            draw_set_alpha(1);
            draw_set_color(c_white);
            draw_rectangle(_bx, _by, _bx + _bw, _by + _bh, true);
            draw_set_color(c_white);
        } else {
            // Upcoming — dark
            draw_set_color(make_color_rgb(50, 50, 70));
            draw_rectangle(_bx, _by, _bx + _bw, _by + _bh, false);
            draw_set_color(make_color_rgb(90, 90, 110));
            draw_rectangle(_bx, _by, _bx + _bw, _by + _bh, true);
            draw_set_color(make_color_rgb(90, 90, 110));
        }

        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_text(_bx + _bw / 2, _by + _bh / 2, _lbl);
        draw_set_valign(fa_top);
        draw_set_alpha(1);
    }
    draw_set_halign(fa_center);
    draw_set_color(c_white);
}

// Side teammate figures (WATCH + PERFORM) — drawn in GUI space, bottom-left
if (state == MG_CheerState.WATCH || state == MG_CheerState.PERFORM) {
    var _ty     = _gh - 72;
    var _cols   = [make_color_rgb(255, 90, 140), make_color_rgb(100, 160, 255), make_color_rgb(140, 255, 120)];
    var _names  = ["You", "A", "B"];
    for (var _i = 0; _i < 3; _i++) {
        var _tx = 36 + _i * 50;
        // Head
        draw_set_color(_cols[_i]);
        draw_circle(_tx, _ty, 9, false);
        // Body
        draw_rectangle(_tx - 7, _ty + 9, _tx + 7, _ty + 26, false);
        // Label
        draw_set_color(c_white);
        draw_set_halign(fa_center);
        draw_text(_tx, _ty + 28, _names[_i]);
    }
    draw_set_color(c_white);
    draw_set_halign(fa_center);
}

// Debug overlay
if (global.debug_mode) {
    draw_set_halign(fa_left);
    draw_set_color(c_aqua);
    draw_text(8, 8,  "STATE:    " + string(state));
    draw_text(8, 22, "R_TIMER:  " + string(routine_timer));
    draw_text(8, 36, "HIT:      " + string(cue_hit[0]) + " " + string(cue_hit[1]) + " " + string(cue_hit[2]));
    draw_text(8, 50, "ELAPSED:  " + string(elapsed_time));
    draw_text(8, 64, "SEQ:      " + key_label(cue_keys[0]) + " " + key_label(cue_keys[1]) + " " + key_label(cue_keys[2]));
    draw_set_color(c_white);
}

// Result overlay
if (state == MG_CheerState.RESOLVE) {
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(result.success ? make_color_rgb(100, 255, 150) : c_red);
    draw_text(_gw div 2, _gh / 2, result_text);
    draw_set_color(c_white);
    draw_set_valign(fa_top);
}

draw_set_halign(fa_left);

/// oMG_Rhythm : Draw GUI
// HUD overlay only — the playfield draws itself in room space (Draw event).

var gw = display_get_gui_width();
var gh = display_get_gui_height();

draw_set_halign(fa_center);
draw_set_valign(fa_top);
draw_set_color(c_white);

// Title
draw_text(gw div 2, 20, title_text);

// Instructions (countdown only)
if (state == MG_RhythmState.COUNTDOWN) {
    draw_set_color(c_gray);
    draw_text(gw div 2, 44, instruction_text);
    draw_set_color(c_white);

    var _n = max(1, ceil((countdown_frames - countdown_timer) / 20));
    draw_set_color(c_yellow);
    draw_text(gw div 2, gh div 2 - 40, string(_n));
    draw_set_color(c_white);
}

// Score + combo (playing / resolve)
if (state != MG_RhythmState.COUNTDOWN) {
    draw_text(gw div 2, 44, "Hits: " + string(hits) + " / " + string(required_hits)
        + "  (" + string(total_notes) + " notes)");
    if (combo > 1) {
        draw_set_color(c_aqua);
        draw_text(gw div 2, 68, string(combo) + " COMBO");
        draw_set_color(c_white);
    }
}

// Debug overlay
if (global.debug_mode) {
    draw_set_halign(fa_left);
    draw_set_color(c_aqua);
    draw_text(8, 8, "STATE: " + string(state));
    draw_text(8, 22, "play_timer: " + string(play_timer));
    draw_text(8, 36, "chibi_lane: " + string(instance_exists(chibi_ref) ? chibi_ref.lane : -1));
    draw_text(8, 50, "hits/miss: " + string(hits) + "/" + string(misses)
        + "  window: " + string(hit_window) + "  spd: " + string(note_speed));
    draw_set_color(c_white);
}

// Result overlay
if (state == MG_RhythmState.RESOLVE) {
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(result.success ? c_lime : c_red);
    draw_text(gw div 2, gh div 2 - 20, result_text);
    draw_set_color(c_white);
    draw_text(gw div 2, gh div 2 + 16, "Hits: " + string(hits) + "/" + string(total_notes)
        + "   Best combo: " + string(best_combo));
}

draw_set_halign(fa_left);
draw_set_valign(fa_top);

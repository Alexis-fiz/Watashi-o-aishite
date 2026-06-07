/// oMG_Classroom : Draw GUI
var gw = display_get_gui_width();
var gh = display_get_gui_height();

draw_set_halign(fa_center);
draw_set_valign(fa_top);
draw_set_color(c_white);

// Title
draw_text(gw div 2, 20, title_text);

// Instruction during countdown
if (state == MG_ClassroomState.COUNTDOWN) {
    draw_set_color(c_gray);
    draw_text(gw div 2, 40, "LEFT / RIGHT to move   STOP when teacher looks!");
    draw_set_color(c_white);
}

// Phase cue label + progress bar during gameplay
if (state == MG_ClassroomState.PLAYING) {
    var label = "";
    var lcol  = c_white;
    switch (teacher_phase) {
        case TEACHER_AWAY:    label = "GO!";      lcol = c_lime;   break;
        case TEACHER_WARNING: label = "CAREFUL!"; lcol = c_yellow; break;
        case TEACHER_LOOKING: label = "FREEZE!";  lcol = c_red;    break;
        case TEACHER_TURNING: label = "...";      lcol = c_gray;   break;
    }
    draw_set_color(lcol);
    draw_text(gw div 2, 40, label);
    draw_set_color(c_white);

    // Distance bar — how close student is to classmate
    if (instance_exists(student_ref) && instance_exists(classmate_ref)) {
        var start_x    = 80;
        var total_dist = abs(classmate_ref.x - start_x);
        var cur_dist   = abs(classmate_ref.x - student_ref.x);
        var prog       = clamp(1 - (cur_dist / total_dist), 0, 1);
        var bar_w      = 160;
        var bar_x      = gw div 2 - bar_w div 2;
        var bar_y      = gh - 28;
        draw_set_color(c_dkgray);
        draw_rectangle(bar_x, bar_y, bar_x + bar_w, bar_y + 10, false);
        draw_set_color(c_aqua);
        draw_rectangle(bar_x, bar_y, bar_x + floor(bar_w * prog), bar_y + 10, false);
        draw_set_color(c_white);
        draw_set_halign(fa_center);
        draw_text(gw div 2, bar_y - 14, "Distance");
    }
}

// Debug overlay
if (global.debug_mode) {
    draw_set_halign(fa_left);
    draw_set_color(c_aqua);
    draw_text(8, 8,  "STATE: "   + string(state));
    draw_text(8, 22, "PHASE: "   + string(teacher_phase));
    draw_text(8, 36, "PT: "      + string(teacher_phase_timer) + "/" + string(phase_durations[teacher_phase]));
    if (instance_exists(student_ref)) {
        draw_text(8, 50, "MOVING: " + string(student_ref.is_moving));
        draw_text(8, 64, "STU_X: "  + string(floor(student_ref.x)));
    }
    draw_set_color(c_white);
}

// Result overlay
if (state == MG_ClassroomState.RESOLVE) {
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(result.success ? c_lime : c_red);
    draw_text(gw div 2, gh div 2, result_text);
    draw_set_color(c_white);
    draw_set_valign(fa_top);
}

draw_set_halign(fa_left);

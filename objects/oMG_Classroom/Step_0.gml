/// oMG_Classroom : Step
elapsed_time++;

// === RESOLVE ===
if (state == MG_ClassroomState.RESOLVE) {
    resolve_timer++;
    if (resolve_timer >= MINIGAME_RESOLVE_FRAMES) {
        encounter_ref.returnFromMinigame(result);
        instance_destroy();
    }
    exit;
}

// === COUNTDOWN ===
if (state == MG_ClassroomState.COUNTDOWN) {
    timer++;
    if (timer >= countdown_dur) {
        state               = MG_ClassroomState.PLAYING;
        teacher_phase       = TEACHER_AWAY;
        teacher_phase_timer = 0;
        phase_durations[0]  = 90 + irandom(30);  // randomize first AWAY window
        show_debug_message("[CLASSROOM] Playing!");
    }
    exit;
}

// Guard
if (!instance_exists(student_ref) || !instance_exists(teacher_ref) || !instance_exists(classmate_ref)) {
    endGame(false);
    exit;
}

// === PLAYING ===

// Advance teacher cycle
teacher_phase_timer++;
if (teacher_phase_timer >= phase_durations[teacher_phase]) {
    teacher_phase_timer = 0;
    teacher_phase = (teacher_phase + 1) mod 4;
    if (teacher_phase == TEACHER_AWAY) {
        phase_durations[0] = 90 + irandom(30);  // vary each AWAY window
    }
    show_debug_message("[CLASSROOM] Teacher phase -> " + string(teacher_phase));
}

// Push display state to teacher each frame
teacher_ref.phase   = teacher_phase;
teacher_ref.phase_t = teacher_phase_timer / phase_durations[teacher_phase];

// WIN: check before caught so reaching classmate mid-watch still succeeds
if (point_distance(student_ref.x, student_ref.y, classmate_ref.x, classmate_ref.y) < 50) {
    endGame(true);
    exit;
}

// CAUGHT: student moved during LOOKING_AT window
if (teacher_phase == TEACHER_LOOKING && student_ref.is_moving) {
    endGame(false);
    exit;
}

// Safety time limit
if (elapsed_time > 720) {
    endGame(false);
}

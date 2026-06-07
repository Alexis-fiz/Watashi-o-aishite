/// oMG_Cafeteria : Create
enum MG_CafeteriaState {
    COUNTDOWN,
    PLAYING,
    RESOLVE
}

// REQUIRED: Contract variables
state         = MG_CafeteriaState.COUNTDOWN;
result        = undefined;
encounter_ref = undefined;
context       = {};

// Child refs
girl_ref = noone;
students = [];

// Timing
timer          = 0;
countdown_dur  = 90;   // 1.5s before students start spawning
time_limit     = 360;  // 6s of gameplay to survive
elapsed_time   = 0;
resolve_timer  = 0;

// Student spawning
spawn_timer    = 0;
spawn_interval = 90;   // frames between spawns (decreases over time)

// UI
title_text  = "Don't drop it!";
result_text = "";

// Spawn the girl immediately so player sees her on entry
girl_ref = instance_create_layer(room_width div 2, room_height - 80, "Instances", oCafeteriaGirl);
girl_ref.manager = id;

show_debug_message("[CAFETERIA] Manager created. girl=" + string(girl_ref));

/// REQUIRED: endGame callback — reports result to EncounterController
function endGame(_success) {
    if (is_undefined(encounter_ref)) {
        show_debug_message("[CAFETERIA] ERROR: encounter_ref undefined!");
        return;
    }

    if (instance_exists(girl_ref)) instance_destroy(girl_ref);
    for (var i = 0; i < array_length(students); i++) {
        if (instance_exists(students[i])) instance_destroy(students[i]);
    }
    students = [];

    result      = { success: _success, timestamp: current_time };
    result_text = _success ? "DELIVERED!" : "DROPPED!";
    state       = MG_CafeteriaState.RESOLVE;
    resolve_timer = 0;

    show_debug_message("[CAFETERIA] Game ended! success=" + string(_success));
}

/// Spawn one student from a random side
function spawnStudent() {
    var from_left = (irandom(1) == 0);
    var sx = from_left ? -30 : room_width + 30;
    var sy = room_height - 72;
    var st = instance_create_layer(sx, sy, "Instances", oCafeteriaStudent);
    st.manager  = id;
    st.move_dir = from_left ? 1 : -1;
    st.spd      = 2 + irandom(2);
    array_push(students, st);
    show_debug_message("[CAFETERIA] Student spawned from " + (from_left ? "left" : "right"));
}

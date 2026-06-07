/// oMG_Baseball : Create
// REQUIRED: State machine
enum MG_BaseballState {
    WAIT_FOR_THROW,
    BALL_APPROACHING,
    BALL_IN_SWING_ZONE,
    RESOLVE
}

// REQUIRED: Contract variables
state         = MG_BaseballState.WAIT_FOR_THROW;
result        = undefined;
encounter_ref = undefined;
context       = {};

// Child object refs
ball_ref   = noone;

// Game config
timer         = 0;
throw_delay   = 90;    // 1.5s countdown before ball is thrown
time_limit    = 300;
elapsed_time  = 0;
resolve_timer = 0;
swing_radius  = 65;    // hit detection radius in room pixels

// UI text
title_text       = "Swing the bat!";
instruction_text = "LEFT / RIGHT to move  |  SPACE to swing";
result_text      = "";

// Spawn batter immediately so player sees it as soon as the room starts
batter_ref = instance_create_layer(room_width div 2, room_height - 80, "Instances", oBatter);

show_debug_message("[BASEBALL] Manager created. Room: " + string(room_width) + "x" + string(room_height) + " batter=" + string(batter_ref));

/// REQUIRED: endGame callback — reports result to EncounterController
function endGame(_success) {
    if (is_undefined(encounter_ref)) {
        show_debug_message("[BASEBALL] ERROR: endGame called but encounter_ref is undefined!");
        return;
    }

    if (instance_exists(ball_ref))   instance_destroy(ball_ref);
    if (instance_exists(batter_ref)) instance_destroy(batter_ref);

    result      = { success: _success, timestamp: current_time };
    result_text = _success ? "HIT!" : "MISS!";
    state       = MG_BaseballState.RESOLVE;
    resolve_timer = 0;

    show_debug_message("[BASEBALL] Game ended! Success: " + string(_success));
}

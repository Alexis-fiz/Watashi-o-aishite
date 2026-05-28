/// oMG_Baseball : Create
/// Reference minigame implementation following the EncounterSkill_Core contract

// REQUIRED: State machine
enum MG_BaseballState {
    WAIT_FOR_THROW,
    BALL_APPROACHING,
    BALL_IN_SWING_ZONE,
    THROW_ANIMATION,
    RESOLVE
}

// REQUIRED: Contract variables
state = MG_BaseballState.WAIT_FOR_THROW;
result = undefined;
encounter_ref = undefined;

// Minigame-specific variables
timer = 0;
throw_delay = 180;  // Frames before ball is thrown
ball_x = room_width div 2;
ball_y = 100;
ball_speed = 0;
player_x = room_width div 2;
player_y = room_height - 100;
swing_ready = false;
swing_cooldown = 0;

// UI text
title_text = "Catch the ball!";
instruction_text = "Press SPACE to swing";
result_text = "";

// Time tracking
time_limit = 300;  // 5 seconds
elapsed_time = 0;

show_debug_message("[BASEBALL] Minigame created! Room size: " + string(room_width) + "x" + string(room_height));
show_debug_message("[BASEBALL] encounter_ref is: " + string(is_undefined(encounter_ref)));

/// REQUIRED: End game callback - report result back to EncounterController
function endGame(_success) {
    if (is_undefined(encounter_ref)) {
        show_debug_message("[BASEBALL] ERROR: endGame called but encounter_ref is undefined!");
        return;
    }
    
    show_debug_message("[BASEBALL] Game ended! Success: " + string(_success));
    
    state = MG_BaseballState.RESOLVE;
    result_text = _success ? "SUCCESS!" : "MISS!";
    result = {
        success: _success,
        timestamp: current_time
    };
    
    // Delay slightly before calling back to allow final draw frame
    call_later(0.1, time_source_units_seconds, function() {
        if (is_undefined(encounter_ref)) return;
        show_debug_message("[BASEBALL] Calling returnFromMinigame()");
        encounter_ref.returnFromMinigame(result);
    });
}

/// oMG_Skirt : Create
enum MG_SkirtState {
    COUNTDOWN,
    PLAYING,
    RESOLVE
}

// Unique prefix: SKIRT_
#macro SKIRT_HIT_THRESHOLD  0.78   // timing_bar must be >= this to win
#macro SKIRT_TIME_LIMIT     600    // 10 seconds max

// Contract variables
state         = MG_SkirtState.COUNTDOWN;
result        = undefined;
encounter_ref = undefined;
context       = {};

// Timing
timer         = 0;
countdown_dur = 90;
elapsed_time  = 0;
resolve_timer = 0;

// Gameplay
hand_t     = 0;       // current cycle angle (radians)
hand_speed = 0.04;    // radians/frame — increases over time
timing_bar = 0;       // 0..1, peaks when hands reach sweet spot

title_text  = "Peek at the skirt!";
result_text = "";

// Spawn children at room center
var _cx = room_width  / 2;
var _cy = room_height / 2;

girl_ref = instance_create_layer(_cx, _cy,           "Instances", oSkirtGirl);
hand_l   = instance_create_layer(_cx - 96, _cy + 20, "Instances", oSkirtHand);
hand_r   = instance_create_layer(_cx + 96, _cy + 20, "Instances", oSkirtHand);

girl_ref.manager = id;

hand_l.manager = id;
hand_l.side    = -1;    // -1 = left side
hand_l.y_offset = 0;

hand_r.manager = id;
hand_r.side    = 1;     // 1 = right side
hand_r.y_offset = 0;

show_debug_message("[SKIRT] Manager created.");

function endGame(_success) {
    if (is_undefined(encounter_ref)) {
        show_debug_message("[SKIRT] ERROR: encounter_ref undefined!");
        return;
    }

    if (instance_exists(girl_ref)) {
        girl_ref.peeked = _success;
    }
    if (instance_exists(hand_l)) instance_destroy(hand_l);
    if (instance_exists(hand_r)) instance_destroy(hand_r);

    result        = { success: _success, timestamp: current_time };
    result_text   = _success ? "NICE PEEK!" : "MISSED!";
    state         = MG_SkirtState.RESOLVE;
    resolve_timer = 0;

    show_debug_message("[SKIRT] Game ended! success=" + string(_success));
}

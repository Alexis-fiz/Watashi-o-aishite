/// oMG_Cheer : Create
enum MG_CheerState {
    COUNTDOWN,
    WATCH,
    PAUSE,
    PERFORM,
    RESOLVE
}

// Unique prefix: CHEER_
#macro CHEER_ROUTINE_DUR   360   // 6s per phase
#macro CHEER_CUE_SHOW_DUR   55   // frames each cue floats
#macro CHEER_HIT_WINDOW     32   // total hit window (±16 frames)
#macro CHEER_PAUSE_DUR     120   // 2s pause between watch and perform

// Contract variables
state         = MG_CheerState.COUNTDOWN;
result        = undefined;
encounter_ref = undefined;
context       = {};

// Timing
timer         = 0;
countdown_dur = 90;
elapsed_time  = 0;
resolve_timer = 0;

// Phase timers
routine_timer = 0;
pause_timer   = 0;

// Cue sequence — one of each key, shuffled
var _pool = [vk_left, vk_up, vk_right];
for (var _i = 2; _i > 0; _i--) {
    var _j   = irandom(_i);
    var _tmp = _pool[_j];
    _pool[_j] = _pool[_i];
    _pool[_i] = _tmp;
}
cue_keys = [_pool[0], _pool[1], _pool[2]];

// Cue timings — evenly spaced with slight randomness
cue_times = [
    55  + irandom(18),
    155 + irandom(18),
    265 + irandom(18),
];

// Per-cue state
cue_spawned = [false, false, false];
cue_hit     = [false, false, false];

title_text  = "Copy the routine!";
result_text = "";

// Helper: readable label for a key
function key_label(_k) {
    switch (_k) {
        case vk_left:  return "LEFT";
        case vk_up:    return "UP";
        case vk_right: return "RIGHT";
    }
    return "?";
}

// Helper: cheerleader pose index for a key
function key_pose(_k) {
    switch (_k) {
        case vk_left:  return 1;
        case vk_up:    return 2;
        case vk_right: return 3;
    }
    return 0;
}

// Spawn head cheerleader at room center
var _cx = room_width  / 2;
var _cy = room_height / 2;
leader_ref = instance_create_layer(_cx, _cy, "Instances", oCheerLeader);
leader_ref.manager = id;

show_debug_message("[CHEER] Manager created. Sequence: "
    + key_label(cue_keys[0]) + " " + key_label(cue_keys[1]) + " " + key_label(cue_keys[2]));

function endGame(_success) {
    if (is_undefined(encounter_ref)) {
        show_debug_message("[CHEER] ERROR: encounter_ref undefined!");
        return;
    }

    if (instance_exists(leader_ref)) instance_destroy(leader_ref);
    with (oCheerCue) instance_destroy();

    result        = { success: _success, timestamp: current_time };
    result_text   = _success ? "PERFECT!" : "WRONG MOVE!";
    state         = MG_CheerState.RESOLVE;
    resolve_timer = 0;

    show_debug_message("[CHEER] Game ended! success=" + string(_success));
}

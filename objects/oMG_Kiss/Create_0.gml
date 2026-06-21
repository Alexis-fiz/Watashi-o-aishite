/// oMG_Kiss : Create
enum MG_KissState {
    COUNTDOWN,
    PLAYING,
    RESOLVE
}

// Teacher watch phases — macros are global, read by oKissTeacher Step/Draw
#macro KISS_T_WALKING 0
#macro KISS_T_WARNING 1
#macro KISS_T_LOOKING 2
#macro KISS_T_TURNING 3

// REQUIRED: Contract variables
state         = MG_KissState.COUNTDOWN;
result        = undefined;
encounter_ref = undefined;
context       = {};

// Child refs
girl_ref     = noone;
boy_ref      = noone;
teacher_refs = [];

// Timing
timer         = 0;
countdown_dur = 90;
elapsed_time  = 0;
resolve_timer = 0;

// Gameplay
is_kissing    = false;
kiss_progress = 0;
kiss_required = 180;   // 3 seconds of kissing = win

title_text  = "Don't get caught!";
result_text = "";

// Spawn couple at center
var _cx = room_width  / 2;
var _cy = room_height / 2 + 20;
girl_ref = instance_create_layer(_cx - 34, _cy, "Instances", oKissGirl);
boy_ref  = instance_create_layer(_cx + 34, _cy, "Instances", oKissBoy);
girl_ref.manager = id;
boy_ref.manager  = id;

// Two teachers walking horizontally at different heights and speeds
var _t1 = instance_create_layer(-50, 88, "Instances", oKissTeacher);
_t1.manager    = id;
_t1.walk_dir   = 1;
_t1.walk_speed = 1.5;
_t1.look_at_x  = 200 + irandom(180);
array_push(teacher_refs, _t1);

var _t2 = instance_create_layer(room_width + 50, 268, "Instances", oKissTeacher);
_t2.manager    = id;
_t2.walk_dir   = -1;
_t2.walk_speed = 1.2;
_t2.look_at_x  = 250 + irandom(140);
array_push(teacher_refs, _t2);

show_debug_message("[KISS] Manager created.");

/// REQUIRED: endGame callback
function endGame(_success) {
    if (is_undefined(encounter_ref)) {
        show_debug_message("[KISS] ERROR: encounter_ref undefined!");
        return;
    }

    if (instance_exists(girl_ref)) instance_destroy(girl_ref);
    if (instance_exists(boy_ref))  instance_destroy(boy_ref);
    for (var _i = 0; _i < array_length(teacher_refs); _i++) {
        if (instance_exists(teacher_refs[_i])) instance_destroy(teacher_refs[_i]);
    }

    result        = { success: _success, timestamp: current_time };
    result_text   = _success ? "SMOOCH!" : "CAUGHT!";
    state         = MG_KissState.RESOLVE;
    resolve_timer = 0;

    show_debug_message("[KISS] Game ended! success=" + string(_success));
}

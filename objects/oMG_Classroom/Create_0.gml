/// oMG_Classroom : Create
enum MG_ClassroomState {
    COUNTDOWN,
    PLAYING,
    RESOLVE
}

// Teacher sub-phases (driven by manager, read by oClassroomTeacher Draw)
// 0 = LOOKING_AWAY   (safe — green light)
// 1 = WARNING        (tight window — start stopping!)
// 2 = LOOKING_AT     (danger — any movement = caught)
// 3 = TURNING_AWAY   (transitioning back)
#macro TEACHER_AWAY        0
#macro TEACHER_WARNING     1
#macro TEACHER_LOOKING     2
#macro TEACHER_TURNING     3

// REQUIRED: Contract variables
state         = MG_ClassroomState.COUNTDOWN;
result        = undefined;
encounter_ref = undefined;
context       = {};

// Child refs
student_ref   = noone;
teacher_ref   = noone;
classmate_ref = noone;

// Timing
timer         = 0;
countdown_dur = 90;
elapsed_time  = 0;
resolve_timer = 0;

// Teacher cycle (manager owns the state machine, pushes to teacher for drawing)
teacher_phase       = TEACHER_AWAY;
teacher_phase_timer = 0;

// Phase durations in frames: [away, warning, looking, turning_back]
// WARNING is deliberately tight — 12 frames (0.2s) to react
phase_durations = [100, 12, 70, 20];

title_text  = "Pass the note!";
result_text = "";

// Spawn objects — classroom layout: student walks right toward classmate
// Teacher stands at front-center watching the class
student_ref   = instance_create_layer(80,              room_height - 80, "Instances", oClassroomStudent);
teacher_ref   = instance_create_layer(room_width / 2,  70,               "Instances", oClassroomTeacher);
classmate_ref = instance_create_layer(room_width - 100, room_height - 80, "Instances", oClassroomClassmate);

student_ref.manager   = id;
teacher_ref.manager   = id;
classmate_ref.manager = id;

// Give teacher its initial display state
teacher_ref.phase   = TEACHER_AWAY;
teacher_ref.phase_t = 0;

show_debug_message("[CLASSROOM] Manager created.");

/// REQUIRED: endGame callback
function endGame(_success) {
    if (is_undefined(encounter_ref)) {
        show_debug_message("[CLASSROOM] ERROR: encounter_ref undefined!");
        return;
    }

    if (instance_exists(student_ref))   instance_destroy(student_ref);
    if (instance_exists(teacher_ref))   instance_destroy(teacher_ref);
    if (instance_exists(classmate_ref)) instance_destroy(classmate_ref);

    result      = { success: _success, timestamp: current_time };
    result_text = _success ? "PASSED!" : "CAUGHT!";
    state       = MG_ClassroomState.RESOLVE;
    resolve_timer = 0;

    show_debug_message("[CLASSROOM] Game ended! success=" + string(_success));
}

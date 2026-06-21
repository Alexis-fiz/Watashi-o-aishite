/// oMG_Cheer : Step
elapsed_time++;

// === RESOLVE ===
if (state == MG_CheerState.RESOLVE) {
    resolve_timer++;
    if (resolve_timer >= MINIGAME_RESOLVE_FRAMES) {
        encounter_ref.returnFromMinigame(result);
        instance_destroy();
    }
    exit;
}

// === COUNTDOWN ===
if (state == MG_CheerState.COUNTDOWN) {
    timer++;
    if (timer >= countdown_dur) {
        state = MG_CheerState.WATCH;
        show_debug_message("[CHEER] Watch phase.");
    }
    exit;
}

// === PAUSE (between watch and perform) ===
if (state == MG_CheerState.PAUSE) {
    pause_timer++;
    if (pause_timer >= CHEER_PAUSE_DUR) {
        state         = MG_CheerState.PERFORM;
        cue_spawned   = [false, false, false];
        routine_timer = 0;
        show_debug_message("[CHEER] Perform phase.");
    }
    exit;
}

// === SHARED: tick, leader pose, cue spawning (WATCH + PERFORM) ===
routine_timer++;

// Update leader pose: active when routine_timer is within a cue's show window
var _active_pose = 0;
for (var _i = 0; _i < 3; _i++) {
    var _age = routine_timer - cue_times[_i];
    if (_age >= 0 && _age < CHEER_CUE_SHOW_DUR) {
        _active_pose = key_pose(cue_keys[_i]);
        break;
    }
}
if (instance_exists(leader_ref)) leader_ref.pose = _active_pose;

// Spawn cue objects at the right frame
for (var _i = 0; _i < 3; _i++) {
    if (!cue_spawned[_i] && routine_timer == cue_times[_i]) {
        var _cue         = instance_create_layer(room_width / 2, room_height / 2 - 68, "Instances", oCheerCue);
        _cue.key_code    = cue_keys[_i];
        _cue.label_text  = key_label(cue_keys[_i]);
        _cue.max_life    = CHEER_CUE_SHOW_DUR;
        cue_spawned[_i] = true;
    }
}

// === WATCH: just wait for routine to finish ===
if (state == MG_CheerState.WATCH) {
    if (routine_timer >= CHEER_ROUTINE_DUR) {
        state         = MG_CheerState.PAUSE;
        pause_timer   = 0;
        routine_timer = 0;
        show_debug_message("[CHEER] Watch done.");
    }
    exit;
}

// === PERFORM: detect input, check window + order ===
if (state == MG_CheerState.PERFORM) {
    // Read press
    var _pressed = -1;
    if (keyboard_check_pressed(vk_left))  _pressed = vk_left;
    if (keyboard_check_pressed(vk_up))    _pressed = vk_up;
    if (keyboard_check_pressed(vk_right)) _pressed = vk_right;

    if (_pressed != -1) {
        // Find the first unhit cue
        var _next = -1;
        for (var _i = 0; _i < 3; _i++) {
            if (!cue_hit[_i]) { _next = _i; break; }
        }

        if (_next == -1) {
            // All already hit — stray press
            endGame(false);
            exit;
        }

        var _in_window = (abs(routine_timer - cue_times[_next]) <= CHEER_HIT_WINDOW / 2);
        var _right_key = (_pressed == cue_keys[_next]);

        if (_in_window && _right_key) {
            cue_hit[_next] = true;
            show_debug_message("[CHEER] Cue " + string(_next) + " HIT.");
            if (cue_hit[0] && cue_hit[1] && cue_hit[2]) {
                endGame(true);
                exit;
            }
        } else {
            show_debug_message("[CHEER] BAD press. window=" + string(_in_window) + " key=" + string(_right_key));
            endGame(false);
            exit;
        }
    }

    // Miss: window closed on an unhit cue
    for (var _i = 0; _i < 3; _i++) {
        if (!cue_hit[_i] && routine_timer > cue_times[_i] + CHEER_HIT_WINDOW / 2) {
            show_debug_message("[CHEER] Missed cue " + string(_i));
            endGame(false);
            exit;
        }
    }

    if (routine_timer >= CHEER_ROUTINE_DUR) {
        endGame(false);
        exit;
    }
}

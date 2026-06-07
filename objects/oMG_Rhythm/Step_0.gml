/// oMG_Rhythm : Step

// === RESOLVE ===
if (state == MG_RhythmState.RESOLVE) {
    resolve_timer++;
    if (resolve_timer >= MINIGAME_RESOLVE_FRAMES) {
        encounter_ref.returnFromMinigame(result);
        instance_destroy();
    }
    exit;
}

// === COUNTDOWN ===
if (state == MG_RhythmState.COUNTDOWN) {
    countdown_timer++;
    if (countdown_timer >= countdown_frames) {
        var _diff = (is_struct(context) && variable_struct_exists(context, "difficulty"))
            ? context.difficulty : 1;
        buildBeatmap(_diff);
        spawnChildren();
        state = MG_RhythmState.PLAYING;
        show_debug_message("[RHYTHM] Playing! diff=" + string(_diff)
            + " need " + string(required_hits) + "/" + string(total_notes));
    }
    exit;
}

// === PLAYING ===
play_timer++;

// Spawn queued notes whose time has come
var _qi = 0;
repeat (array_length(note_queue)) {
    var _q = note_queue[_qi];
    if (play_timer >= _q.spawn_time) {
        var _obj = _q.is_hold ? oRhythmNoteHold : oRhythmNote;
        var _n   = instance_create_layer(spawn_x, lane_y[_q.lane], "Instances", _obj);
        _n.setup(id, chibi_ref, _q.lane, note_speed, hit_window, hit_x, _q.hold_len);
        array_delete(note_queue, _qi, 1);
    } else {
        _qi++;
    }
}

// SPACE pressed: find closest hittable note on the chibi's lane
if (keyboard_check_pressed(vk_space) && instance_exists(chibi_ref)) {
    var _cl    = chibi_ref.lane;
    var _hx    = hit_x;
    var _hw    = hit_window;
    var _best  = noone;
    var _bestd = _hw + 1;

    with (oRhythmNote) {
        if (note_state != 0 || lane_index != _cl) continue;
        var _d = abs(x - _hx);
        if (_d <= _hw && _d < _bestd) { _bestd = _d; _best = id; }
    }
    if (instance_exists(_best)) { _best.tryHit(); }

    with (oRhythmNoteHold) {
        if (note_state != 0 || lane_index != _cl) continue;
        if (abs(x - _hx) <= _hw) { tryGrab(); break; }
    }
}

// End condition: all notes have been resolved
if (notes_resolved >= total_notes) {
    endGame(hits >= required_hits);
    exit;
}

if (play_timer >= time_limit) {
    endGame(hits >= required_hits);
}

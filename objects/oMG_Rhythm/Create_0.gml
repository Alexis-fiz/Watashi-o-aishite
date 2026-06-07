/// oMG_Rhythm : Create

enum MG_RhythmState {
    COUNTDOWN,
    PLAYING,
    RESOLVE
}

// REQUIRED: Contract variables
state         = MG_RhythmState.COUNTDOWN;
result        = undefined;
encounter_ref = undefined;
context       = {};
resolve_timer = 0;
depth         = 100;

// === Layout ===
lane_count   = 3;
lane_y       = [110, 180, 250];
hit_x        = 150;
spawn_x      = 670;
string_end_x = 630;

// === Tuning (set by buildBeatmap) ===
note_speed = 3.0;
hit_window = 36;

// === Child refs ===
chibi_ref = noone;
lane_refs = [];

// === Beatmap ===
total_notes    = 10;
note_queue     = [];
notes_resolved = 0;
required_hits  = 6;
hits           = 0;
misses         = 0;
combo          = 0;
best_combo     = 0;

// === Timing ===
play_timer       = 0;
countdown_frames = 60;
countdown_timer  = 0;
time_limit       = 1300;

// === UI ===
result_text      = "";
title_text       = "Hit the notes!";
instruction_text = "UP / DOWN  |  SPACE to hit / hold";

function buildBeatmap(_diff) {
    _diff = clamp(_diff, 1, 3);
    note_speed = 2.6 + _diff * 0.5;
    hit_window = 40 - _diff * 3;

    note_queue = [];
    var _t           = 45;
    var _gap         = 62 - _diff * 6;
    var _hold_chance = 0.25 + _diff * 0.05;

    for (var i = 0; i < total_notes; i++) {
        var _lane    = irandom(lane_count - 1);
        var _is_hold = (random(1) < _hold_chance);
        var _hlen    = _is_hold ? choose(36, 50, 64) : 0;
        array_push(note_queue, {
            lane:       _lane,
            is_hold:    _is_hold,
            hold_len:   _hlen,
            spawn_time: _t
        });
        _t += _gap + (_is_hold ? _hlen : 0) + irandom(12);
    }

    required_hits = ceil(total_notes * 0.6);
}

function spawnChildren() {
    for (var l = 0; l < lane_count; l++) {
        var lr        = instance_create_layer(0, lane_y[l], "Instances", oRhythmLane);
        lr.lane_index = l;
        lr.hit_x      = hit_x;
        lr.string_end_x = string_end_x;
        array_push(lane_refs, lr);
    }
    chibi_ref = instance_create_layer(hit_x, lane_y[1], "Instances", oRhythmChibi);
    chibi_ref.setup(lane_count, lane_y, hit_x);
    for (var l = 0; l < lane_count; l++) {
        lane_refs[l].chibi_ref = chibi_ref;
    }
}

function onNoteHit(_quality) {
    hits++;
    combo++;
    best_combo = max(best_combo, combo);
    if (instance_exists(chibi_ref)) chibi_ref.squash = 1;
}

function onNoteMiss() {
    misses++;
    combo = 0;
}

function onNoteResolved() {
    notes_resolved++;
}

function endGame(_success) {
    if (is_undefined(encounter_ref)) {
        show_debug_message("[RHYTHM] ERROR: endGame called but encounter_ref is undefined!");
        return;
    }

    if (instance_exists(chibi_ref)) instance_destroy(chibi_ref);
    with (oRhythmLane)     instance_destroy();
    with (oRhythmNote)     instance_destroy();
    with (oRhythmNoteHold) instance_destroy();
    with (oRhythmFeedback) instance_destroy();

    result = {
        success:    _success,
        hits:       hits,
        total:      total_notes,
        best_combo: best_combo
    };
    result_text   = _success ? "CLEARED!" : "FAILED!";
    state         = MG_RhythmState.RESOLVE;
    resolve_timer = 0;

    show_debug_message("[RHYTHM] Game ended! Success: " + string(_success)
        + " hits=" + string(hits) + "/" + string(total_notes));
}

show_debug_message("[RHYTHM] Manager created.");

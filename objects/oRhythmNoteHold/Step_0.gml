/// oRhythmNoteHold : Step
x -= note_speed;

if (note_state == 0) {
    if (x < hit_x - hit_window) {
        var _fb = instance_create_layer(hit_x, y - 20, "Instances", oRhythmFeedback);
        _fb.setup("MISS!", c_red);
        note_state = 3;
        manager.onNoteMiss();
        manager.onNoteResolved();
        instance_destroy();
    }
    exit;
}

if (note_state == 1) {
    var _broke = !keyboard_check(vk_space)
        || !instance_exists(chibi_ref)
        || (chibi_ref.lane != lane_index);

    if (_broke) {
        var _fb = instance_create_layer(hit_x, y - 20, "Instances", oRhythmFeedback);
        _fb.setup("DROPPED!", c_red);
        note_state = 3;
        manager.onNoteMiss();
        manager.onNoteResolved();
        instance_destroy();
        exit;
    }

    if (x + hold_px <= hit_x) {
        var _fb = instance_create_layer(hit_x, y - 20, "Instances", oRhythmFeedback);
        _fb.setup("GREAT!", c_lime);
        note_state = 2;
        manager.onNoteHit("GREAT!");
        manager.onNoteResolved();
        instance_destroy();
    }
}

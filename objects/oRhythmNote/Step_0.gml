/// oRhythmNote : Step
x -= note_speed;

if (x < hit_x - hit_window) {
    var _fb = instance_create_layer(hit_x, y - 20, "Instances", oRhythmFeedback);
    _fb.setup("MISS!", c_red);
    note_state = 2;
    manager.onNoteMiss();
    manager.onNoteResolved();
    instance_destroy();
}

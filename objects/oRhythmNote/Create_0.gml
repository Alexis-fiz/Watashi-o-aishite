/// oRhythmNote : Create
// note_state: 0 = INCOMING, 1 = HIT, 2 = MISS
depth       = 20;
manager     = noone;
chibi_ref   = noone;
lane_index  = 0;
note_speed  = 3;
hit_window  = 36;
hit_x       = 150;
note_state  = 0;

function setup(_mgr, _chibi, _lane, _speed, _window, _hx, _unused) {
    manager    = _mgr;
    chibi_ref  = _chibi;
    lane_index = _lane;
    note_speed = _speed;
    hit_window = _window;
    hit_x      = _hx;
}

function tryHit() {
    var _dist    = abs(x - hit_x);
    var _quality = (_dist < hit_window * 0.4) ? "PERFECT!" : "GOOD!";
    var _col     = (_dist < hit_window * 0.4) ? c_aqua : c_lime;
    var _fb = instance_create_layer(hit_x, y - 20, "Instances", oRhythmFeedback);
    _fb.setup(_quality, _col);
    note_state = 1;
    manager.onNoteHit(_quality);
    manager.onNoteResolved();
    instance_destroy();
}

/// oRhythmNoteHold : Create
// note_state: 0 = INCOMING, 1 = HOLDING, 2 = HIT, 3 = MISS
depth       = 20;
manager     = noone;
chibi_ref   = noone;
lane_index  = 0;
note_speed  = 3;
hit_window  = 36;
hit_x       = 150;
hold_px     = 0;    // tail length in pixels, precomputed in setup
note_state  = 0;

function setup(_mgr, _chibi, _lane, _speed, _window, _hx, _hold_len) {
    manager    = _mgr;
    chibi_ref  = _chibi;
    lane_index = _lane;
    note_speed = _speed;
    hit_window = _window;
    hit_x      = _hx;
    hold_px    = _hold_len * _speed;
}

function tryGrab() {
    note_state = 1;
}

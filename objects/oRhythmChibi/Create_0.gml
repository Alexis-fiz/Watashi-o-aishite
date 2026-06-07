/// oRhythmChibi : Create
depth      = 10;
lane       = 1;
lane_count = 3;
lane_y     = [];
squash     = 0;

function setup(_lane_count, _lane_y, _hit_x) {
    lane_count = _lane_count;
    lane_y     = _lane_y;
    lane       = 1;
    x          = _hit_x;
    y          = lane_y[lane];
}

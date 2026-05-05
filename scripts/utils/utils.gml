function scr_set_lane(_lane, _height) {
    lane_index = _lane;
    y = global.lane_y[_lane] - _height / 2;
}
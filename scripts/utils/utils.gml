function scr_set_lane(_lane, _height) {
    lane_index = _lane;
    y = global.lane_y[_lane] - _height / 2;
}

function scr_beam_progress(_beam) {
    if (!instance_exists(_beam)) {
        return 0;
    }
    if (!_beam.travel_time_ms) {
        return 1;
    }
    return clamp(_beam.time_accumulated / _beam.travel_time_ms, 0, 1);
}

function scr_beam_has_reached_target(_beam) {
    return scr_beam_progress(_beam) >= 1;
}

function log() {
	var date = date_current_datetime();
	var time = string(date_get_hour(date)) + ":" + string(date_get_minute(date)) + ":" + string(current_time);
	var str = "[" + time + "]  ";

	for (var a=0; a < argument_count; a++) {
		str += string(argument[a]);
	}
	show_debug_message(str);
}

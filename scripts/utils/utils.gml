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

function wait(_seconds, _callback = undefined) {
    var _timer = {
        time: 0,
        duration: _seconds,
        callback: _callback,
        is_finished: false,
        update: function() {
            if (is_finished) return true; 
            time += delta_time / 1000000;
            if (time >= duration) {
                is_finished = true;
                if (is_callable(callback)) {
                    callback();
                }
                return true;
            }
            return false;
        }
    };
    return _timer; 
}
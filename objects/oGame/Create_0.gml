// Total lanes
global.lane_count = 5;
global.lane_y = array_create(global.lane_count);

// Start from bottom
var current_y = room_height;

// Bottom → Top
for (var i = 0; i < global.lane_count; i++) {
	global.lane_y[i] = current_y;
	if (i == PLAYER_INDEX) {
		current_y -= PLAYER_SPACING;
	} else {
		current_y -= LANE_SPACING;
	}
}

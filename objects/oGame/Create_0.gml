game_set_speed(60, gamespeed_fps);

// Total lanes
global.lane_count = 5;
global.lane_y = array_create(global.lane_count);

global.Resolution = {
    width : RESOLUTION_WIDTH,
    height : RESOLUTION_HEIGHT,
    scale : 1
};

// Room transition data
global.targerRoom = -1;
global.targetX = -1;
global.targetY = -1;
global.targetDirection = 0;


global.minigames = {
    trace: undefined  
};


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

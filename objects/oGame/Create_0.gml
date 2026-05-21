game_set_speed(60, gamespeed_fps);

// Total lanes
global.lane_count = 5;
global.lane_y = array_create(global.lane_count);

global.Resolution = {
    width : RESOLUTION_WIDTH,
    height : RESOLUTION_HEIGHT,
    scale : 1
};

global.minigames = {
    trace: undefined  
};

global.current_floor_id = "school_floor1";

global.floor_defs = {};
global.floor_runtime = {};

// Room transition data
global.targetRoom = -1;
global.player_snapshot = undefined;

initializeFloors();
initializeRuntimeState();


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
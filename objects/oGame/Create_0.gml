game_set_speed(60, gamespeed_fps);

gpu_set_texfilter(false);

global.debug_mode = false;

view_enabled = true;
view_visible[0] = true;

// ==========================================
// Resolution System
// ==========================================

global.Resolution = {

    // Actual game window
    window_width  : RESOLUTION_WIDTH,
    window_height : RESOLUTION_HEIGHT,

    // Current internal render resolution
    internal_width  : RESOLUTION_WIDTH,
    internal_height : RESOLUTION_HEIGHT,
    scale : 1
};

global.ResolutionPresets = {

    main : {
        w : RESOLUTION_WIDTH,
        h : RESOLUTION_HEIGHT
    },

    minigame : {
        w : RESOLUTION_WIDTH_SMALL,
        h : RESOLUTION_HEIGHT_SMALL
    }
};

global.RoomResolutionMap = {

    rm_school_floor1 : global.ResolutionPresets.main,
    rm_school_floor2 : global.ResolutionPresets.main,

    rm_minigame : global.ResolutionPresets.minigame,
    // rm_button_game : global.ResolutionPresets.minigame
};

// Fixed game window
window_set_size(
    global.Resolution.window_width,
    global.Resolution.window_height
);

// ==========================================
// Existing setup
// ==========================================

// Total lanes
global.lane_count = 5;
global.lane_y = array_create(global.lane_count);

global.current_floor_id = "school_floor1";
// Scene mode: "normal" = regular gameplay, "minigame" = in minigame room, "returning" = restored snapshot
global.scene_mode = "normal";
global.floor_defs = {};
global.floor_runtime = {};

// Room transition data
global.targetRoom = -1;
global.player_snapshot = undefined;

initializeFloors();
initializeRuntimeState();
initGlobalEncounters();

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
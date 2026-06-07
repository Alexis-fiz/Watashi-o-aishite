/// oMinigameHost : Create
/// Bridge object that spawns and manages the active minigame instance

active_game = undefined;
game_result = undefined;

// Get encounter definition from controller
var def = oEncounterController.current_encounter;

if (is_undefined(def)) {
    show_debug_message("ERROR: No current encounter defined!");
    instance_destroy();
    exit;
}

// Spawn the minigame instance
active_game = instance_create_layer(
    room_width div 2,
    room_height div 2,
    "Instances",
    def.obj
);

// Pass reference to controller so minigame can call back
if (instance_exists(active_game)) {
    active_game.encounter_ref = oEncounterController;
    active_game.context = oEncounterController.encounter_context;
}

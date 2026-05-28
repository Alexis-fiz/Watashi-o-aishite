/// Encounter Utilities - Higher-level encounter flow management

/// Initialize global encounter system on game start
function initGlobalEncounters() {
    // Initialize encounter registry
    initEncounterRegistry();
    
    // Create encounter controller if it doesn't exist
    if (!instance_exists(oEncounterController)) {
        instance_create_layer(0, 0, "Controllers", oEncounterController);
    }
}

/// Trigger an encounter by ID from anywhere in the game
/// This is the main API for starting minigames from overworld code
function triggerEncounter(_encounter_id) {
    if (!instance_exists(oEncounterController)) {
        show_debug_message("ERROR: EncounterController does not exist!");
        return false;
    }
    
    return oEncounterController.startEncounter(_encounter_id);
}

/// Check if currently in a minigame
function isInMinigame() {
    return global.scene_mode == "minigame";
}

/// Get result of last completed encounter
function getLastEncounterResult() {
    if (instance_exists(oEncounterController)) {
        return oEncounterController.last_result;
    }
    return undefined;
}

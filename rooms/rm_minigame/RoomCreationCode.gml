/// rm_minigame : Room Creation Code
/// Initialize minigame room and spawn the minigame host

// Initialize encounter registry if needed
if (is_undefined(global.encounter_registry)) {
    initEncounterRegistry();
}

// Spawn the minigame host bridge object
instance_create_layer(0, 0, "Instances", oMinigameHost);

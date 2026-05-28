/// Encounter Registry - Central definition system for all minigames
/// Manages all available encounters and their metadata

function initEncounterRegistry() {
    global.encounter_registry = {
        // Template: name: { obj: oObject, duration: frames, difficulty: 1-3, tags: ["tag1", "tag2"] }
        baseball: {
            obj: oMG_Baseball,
            duration: 300,  // 5 seconds @ 60fps
            difficulty: 1,
            tags: ["reaction", "timing"],
            name: "Catch!"
        }
    };
}

/// Get encounter definition by ID
function getEncounterDef(_id) {
    if (is_undefined(global.encounter_registry)) {
        initEncounterRegistry();
    }
    
    return global.encounter_registry[$ _id];
}

/// Get random encounter from registry
function getRandomEncounter() {
    if (is_undefined(global.encounter_registry)) {
        initEncounterRegistry();
    }
    
    var keys = struct_get_names(global.encounter_registry);
    var count = array_length(keys);
    
    if (count == 0) return undefined;
    
    var idx = irandom(count - 1);
    return keys[idx];
}

/// List all encounter IDs
function getAllEncounters() {
    if (is_undefined(global.encounter_registry)) {
        initEncounterRegistry();
    }
    
    return struct_get_names(global.encounter_registry);
}

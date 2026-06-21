/// Encounter Registry - Central definition system for all minigames
/// Manages all available encounters and their metadata

function initEncounterRegistry() {
    global.encounter_registry = {
        // Template: name: { obj: oObject, duration: frames, difficulty: 1-3, tags: ["tag1", "tag2"] }
        //baseball: {
        //    obj: oMG_Baseball,
        //    duration: 300,  // 5 seconds @ 60fps
        //    difficulty: 1,
        //    tags: ["reaction", "timing"],
        //    name: "Catch!"
        //},
        rhythm: {
            obj: oMG_Rhythm,
            duration: 900,  // load-bearing: watchdog = duration * 2 (~30s, safely above ~21s play + 5s resolve)
            difficulty: 2,
            tags: ["rhythm", "timing"],
            name: "Love Beat"
        },
        //cafeteria: {
        //    obj: oMG_Cafeteria,
        //    duration: 600,  // 1.5s countdown + 6s play + 5s resolve, watchdog at 1200
        //    difficulty: 2,
        //    tags: ["balance", "dodging", "movement"],
        //    name: "Don't Drop It!"
        //},
        //kiss: {
            //obj: oMG_Kiss,
            //duration: 660,  // 1.5s countdown + 11s max play + 5s resolve, watchdog at 1320
            //difficulty: 2,
            //tags: ["stealth", "timing", "reaction"],
            //name: "Secret Kiss!"
        //},
        //skirt: {
            //obj: oMG_Skirt,
            //duration: 720,  // 1.5s countdown + 10s max play + 5s resolve, watchdog at 1440
            //difficulty: 2,
            //tags: ["timing", "reaction"],
            //name: "Peek at the Skirt!"
        //},
        //cheer: {
          //  obj: oMG_Cheer,
            //duration: 960,  // 1.5s countdown + 6s watch + 2s pause + 6s perform + 5s resolve, watchdog at 1920
            //difficulty: 2,
            //tags: ["memory", "timing", "rhythm"],
            //name: "Cheer Team!"
        //}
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

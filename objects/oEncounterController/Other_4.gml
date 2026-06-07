/// oEncounterController : Other_4 (Room Start)
if (global.scene_mode == "minigame") {
    state = EncounterState.IN_MINIGAME;
    minigame_watchdog_timer = 0;
    show_debug_message("[ENCOUNTER] Room Start: state = IN_MINIGAME");
} else if (global.scene_mode == "returning") {
    state = EncounterState.IDLE;
    show_debug_message("[ENCOUNTER] Room Start: state = IDLE");
}

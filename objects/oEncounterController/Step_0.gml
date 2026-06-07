/// oEncounterController : Step
if (state == EncounterState.IN_MINIGAME) {
    minigame_watchdog_timer++;
    if (!is_undefined(current_encounter)) {
        var _limit = current_encounter.duration * 2;
        if (minigame_watchdog_timer > _limit) {
            show_debug_message("[ENCOUNTER] WATCHDOG: minigame exceeded timeout, forcing failure");
            returnFromMinigame({ success: false, reason: "timeout" });
        }
    }
}

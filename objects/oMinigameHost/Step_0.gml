/// oMinigameHost : Step
/// Monitor minigame lifecycle and cleanup

// If minigame was destroyed without calling endGame, treat as failure
if (!instance_exists(active_game)) {
    oEncounterController.returnFromMinigame({
        success: false,
        reason: "minigame_crashed"
    });
    instance_destroy();
}

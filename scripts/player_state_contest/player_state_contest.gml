function PlayerStateContest() {
    move_speed   = 0;
    sprite_index = sContesting;
    holding_beam = true;  // keep the player beam alive during the contest

    // Guard: target vanished unexpectedly
    if (target == noone || !instance_exists(target)) {
        holding_beam = false;
        if (instance_exists(active_beam)) instance_destroy(active_beam);
        active_beam   = noone;
        current_state = PlayerStateFree;
        return;
    }

    // Freeze the boy so he doesn't wander mid-contest
    with (target) { movement_pause_timer = 60; }

    // Ensure beam exists (safety re-creation if it was lost)
    if (!instance_exists(active_beam)) {
        active_beam        = instance_create_layer(x, y, "FX", oBeam);
        active_beam.target = target;
        active_beam.owner  = id;
    }
    active_beam.target = target;

    // Each click adds progress — pressed so held-down doesn't auto-fill
    if (mouse_check_button_pressed(mb_left)) {
        scr_capture_manager_add_contest_progress(target, CONTEST_CLICK_DAMAGE);
    }

    // Win: bar filled
    if (scr_capture_manager_check_contest_won(target)) {
        holding_beam = false;
        if (instance_exists(active_beam)) instance_destroy(active_beam);
        active_beam = noone;
        scr_capture_manager_trigger_encounter(target);
        target        = noone;
        current_state = PlayerStateFree;
        return;
    }

    // Loss: bar drained to zero — boy and girls disappear, no minigame
    if (scr_capture_manager_check_contest_expired(target)) {
        holding_beam = false;
        if (instance_exists(active_beam)) instance_destroy(active_beam);
        active_beam = noone;
        scr_capture_manager_fail_contest(target);
        target        = noone;
        current_state = PlayerStateFree;
        return;
    }
}

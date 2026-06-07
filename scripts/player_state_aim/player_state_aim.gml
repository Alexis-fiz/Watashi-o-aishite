function PlayerStateAim() {
    move_speed = 0;
    sprite_index = sAiming;

    // CRITICAL: Validate target still exists
    if (target == noone || !instance_exists(target)) {
        current_state = PlayerStateFree;
        target = noone;
        if (instance_exists(active_beam)) instance_destroy(active_beam);
        active_beam = noone;
        return;
    }

    var turn_direction = x - target.x;
    with (target) {
        if (movement_pause_timer <= 0) {
            movement_pause_timer = PLAYER_AIM_FREEZE_FRAMES;
        }
        facing = sign(turn_direction);
        image_xscale = facing;
    }

    var stop_aiming = collision_point(mouse_x, mouse_y, oSchoolBoy, true, true) != target;

    // Create beam ONCE
    if (!instance_exists(active_beam)) {
        active_beam = instance_create_layer(x, y, "FX", oBeam);
        active_beam.target = target;
        active_beam.owner = id;
    }
    active_beam.target = target;

    if (holding_beam && scr_beam_has_reached_target(active_beam)) {
        target.being_targeted = true;

        // Poll: girls have joined — hand off to PlayerStateContest
        if (target.girl_joining) {
            scr_capture_manager_start_contest(target);
            target.being_targeted = false;
            // beam stays alive — PlayerStateContest maintains holding_beam = true
            current_state = PlayerStateContest;
            return;
        }
    }

    // Cancel: mouse left target or beam released
    if (!holding_beam || stop_aiming) {
        target.being_targeted = false;
        if (instance_exists(active_beam)) instance_destroy(active_beam);
        active_beam = noone;
        current_state = PlayerStateFree;
        target = noone;
        return;
    }
}

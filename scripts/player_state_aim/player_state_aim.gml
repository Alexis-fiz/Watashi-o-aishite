function PlayerStateAim() {
	move_speed = 0;
	sprite_index = sAiming;

    if (target == noone || !instance_exists(target)) {
        current_state = PlayerStateFree;
        target = noone;
        return;
    }

	var turn_direction = x - target.x;
    with (target) {
        if (movement_pause_timer <= 0) {
            movement_pause_timer = 50;
        }
		facing = sign(turn_direction);
		image_xscale = facing;
    }
    var hover_target = collision_point(
        mouse_x,
        mouse_y,
        oSchoolBoy,
        true,
        true
    );
    var stop_aiming = false;
    if (hover_target != target) {
        stop_aiming = true;
    }

    // create beam ONCE
    if (!instance_exists(active_beam)) {
        active_beam = instance_create_layer(x, y, "FX", oBeam);
        active_beam.target = target;
        active_beam.owner = id;
    }

    // update beam target continuously (important)
    active_beam.target = target;
	
	if (holding_beam && scr_beam_has_reached_target(active_beam)) {
		target.being_targeted = true
	}

    // cancel condition
    if (!holding_beam || stop_aiming) {
		target.being_targeted = false
        if (instance_exists(active_beam)) instance_destroy(active_beam);
        active_beam = noone;
        current_state = PlayerStateFree;
        target = noone;
        return;
    }
}
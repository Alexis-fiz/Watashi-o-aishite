function playerStateAim() {
	sprite_index = sPlayer;
    current_speed = 0;

    with (target) {
		moving = false;
		being_targeted = true;
		// lower his movespeed
	}


	if (target != noone && instance_exists(target)) {
		var turn_direction = oPlayer.x - target.x;
		if (turn_direction != 0) {
			target.facing = sign(turn_direction);
		}
		target.image_xscale = target.facing;
	}

	holding_beam = mouse_check_button(mb_left);

	// Decrement buffer frames
	if (aim_buffer_frames > 0) {
		aim_buffer_frames--;
	}

	// Check if mouse is still hovering over target
	var hover_target = collision_point(
		mouse_x,
		mouse_y,
		oSchoolBoy,
		true,   // precise collision
		true    // notme
	);


	// If not hovering over target and buffer is done, return to free state
	if (hover_target != target && aim_buffer_frames == 0) {
		current_state = PlayerStateFree;
		with (target) {
			moving = true;
			being_targeted = false;
		}
		target = noone;
		return;
	}

    return;
}
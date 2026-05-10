function playerStateAim() {
	sprite_index = sPlayer;
    current_speed = 0;

	with (target) {
		moving = false;
		// lower his movespeed
	}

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
		}
		target = noone;
		return;
	}

	// If clicking, go to beam state
	if (mouse_check_button_pressed(mb_left)) {
		log("Firing beam at: " + string(target));
		//current_state = playerStateBeam;
	}
    return;
}
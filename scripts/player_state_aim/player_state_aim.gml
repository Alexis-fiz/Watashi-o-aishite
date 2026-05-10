function playerStateAim() {
	sprite_index = sPlayer;
    current_speed = 0;

	with (target) {
		moving = false;
		// lower his movespeed
	}

	if (mouse_check_button_pressed(mb_left)) {
		log("Targeting: " + string(target));
		with (target) {
			// NPC state hit love
		}
		//current_state = playerStateBeam
    }
    return;
}
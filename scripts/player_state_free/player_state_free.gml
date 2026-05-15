function PlayerStateFree() {
    var move_dir = 0;

    if (keyboard_check(ord("A")) || keyboard_check(vk_left)) {
        move_dir -= 1;
    }

    if (keyboard_check(ord("D")) || keyboard_check(vk_right)) {
        move_dir += 1;
    }


    var hover_target = collision_point(
        mouse_x,
        mouse_y,
        oSchoolBoy,
        true,   // precise collision
        true    // notme
    );
	
	if (hover_target != noone) {
		//TODO set aiming sprite 
	    target = hover_target;
	    target.movement_pause_timer = 50;
		
		// make target look at player
	    target.facing = sign(oPlayer.x - target.x);
	    target.image_xscale = target.facing;
	}

	if (hover_target != noone && mouse_check_button(mb_left)) {
	    target = hover_target;
	    current_state = playerStateAim;
	}

    var is_sprinting = keyboard_check(vk_shift);

    var base_speed = move_speed_run;

    if (is_sprinting) {
        base_speed *= 1.5;
    }

    var target_speed = 0;

    if (move_dir != 0) {
        target_speed = base_speed;
    }

    current_speed = lerp(
        current_speed,
        target_speed,
        accel
    );

    var move_amount = move_dir * current_speed;

    if (!place_meeting(x + move_amount, y, oWall)) {
        x += move_amount;
    }

    if (move_dir != 0) {
        facing = move_dir;
    }

    image_xscale = facing;
}
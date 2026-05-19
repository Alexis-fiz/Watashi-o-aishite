function PlayerStateFree() {
	var going_left = keyboard_check(ord("A")) || keyboard_check(vk_left);
	var going_right = keyboard_check(ord("D")) || keyboard_check(vk_right);
	var is_sprinting = keyboard_check(vk_shift);

	
	var base_speed = move_speed_run;
    var move_dir = 0;
    if (going_left) {
        move_dir -= 1;
    }
    if (going_right) {
        move_dir += 1;
    }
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
	    target.facing = sign(oPlayer.x - target.x);
	    target.image_xscale = target.facing;
	}

	if (hover_target != noone && holding_beam) {
        if (!instance_exists(active_beam)) {
            active_beam = instance_create_layer(x, y, "FX", oBeam);
            active_beam.target = hover_target;
            active_beam.owner = id;
        }
        if (instance_exists(active_beam)) {
            if (scr_beam_has_reached_target(active_beam)) {
                target = hover_target;
                current_state = PlayerStateAim;
                current_speed = 0;
                return;
            }
        }
    }
}
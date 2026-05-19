function playerStateAim() {
	if (target == noone || !instance_exists(target)) {
        current_state = PlayerStateFree;
        target = noone;
        return;
    }
	
	log("holding_beam", holding_beam);
	if (!holding_beam) {
		current_state = PlayerStateFree;
        target = noone;
        return;
	}
    //--------------------------------------------------
    // PLAYER LOCKED IN AIM MODE
    //--------------------------------------------------
    sprite_index = sPlayer;
	current_speed = 0;
	
	if (aim_buffer_frames > 0) {
        aim_buffer_frames--;
    }

    //--------------------------------------------------
    // TARGET BEHAVIOR
    //--------------------------------------------------
	var turn_direction = x - target.x;
    with (target) {
        if (movement_pause_timer <= 0) {
            movement_pause_timer = 50;
        }
		facing = sign(turn_direction);
		image_xscale = target.facing;
		being_targeted = true;
    }
    //--------------------------------------------------
    // CURRENT HOVER TARGET
    //--------------------------------------------------
    var hover_target = collision_point(
        mouse_x,
        mouse_y,
        oSchoolBoy,
        true,
        true
    );

    //--------------------------------------------------
    // DETERMINE IF AIM SHOULD STOP
    //--------------------------------------------------
    var stop_aiming = false;

    // Mouse left target
    if (hover_target != target && aim_buffer_frames == 0) {
        stop_aiming = true;
    }

    //--------------------------------------------------
    // EXIT AIM STATE
    //--------------------------------------------------
    if (stop_aiming) {
        current_state = PlayerStateFree;
        if (target != noone && instance_exists(target)) {
            with (target) {
                being_targeted = false;
                movement_pause_timer = 0;
            }
        }
        target = noone;
        holding_beam = false;
        return;
    }
    return;
}
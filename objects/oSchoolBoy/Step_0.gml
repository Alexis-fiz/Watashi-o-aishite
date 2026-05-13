// Inherit the parent event
event_inherited();

if (being_targeted) {
    if (instance_exists(oPlayer) && oPlayer.holding_beam) {
		if (!alert_nearby) {
			alert_nearby = true;
		}
		sprite_index = sBoyHit;
        love_progress += 1; // Adjust rate as needed
        if (love_progress >= love_required) {
            love_progress = love_required; // Cap it
            captured = true;
            being_targeted = false; // Stop targeting once captured
        }
    }
}

if (captured) {
	scr_set_lane(PLAYER_INDEX, LANE_SPACING);
	var follower = {
	    sprite : sSchoolBoy,
	    x : x,
	    y : y,
	};
	array_push(oPlayer.followers, follower);
	instance_destroy();
}


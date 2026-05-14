// Wait before choosing a new target
if (wait_timer > 0) {
    wait_timer--;
} else {
	if (moving) { 
		// If reached target, pick a new one
	    if (abs(x - target_x) < 2) {
	        target_x = home_x + random_range(-wander_radius, wander_radius);
	        wait_timer = irandom_range(wait_min, wait_max);
	    }
	    // Move toward target
	    var dir = sign(target_x - x);
	    if (dir != 0) {
	        facing = dir;
	        image_xscale = facing;
	    }
	    x += dir * move_speed;
	}
   
}

// Clamp to allowed range
x = clamp(x, home_x - wander_radius, home_x + wander_radius);

//==================================================
// TARGETED / LOVE BUILDUP
//==================================================
if (being_targeted) {
    if (instance_exists(oPlayer) && oPlayer.holding_beam) {
        //--------------------------------------------------
        // FIRST TIME ALERTING GIRLS
        //--------------------------------------------------
        if (!alert_nearby) {
            alert_nearby = true;
            // Reset array just in case
            alerted_girls = [];
            // Camera bounds
            var cam = view_camera[0];
            var vx = camera_get_view_x(cam);
            var vy = camera_get_view_y(cam);
            var vw = camera_get_view_width(cam);
            var vh = camera_get_view_height(cam);

            //--------------------------------------------------
            // FIND VISIBLE GIRLS
            //--------------------------------------------------
            with (oSchoolGirl) {
                if (
                    x >= vx &&
                    x <= vx + vw &&
                    y >= vy &&
                    y <= vy + vh
                ) {
                    // Prevent duplicates
                    var already_added = false;
                    for (var i = 0; i < array_length(other.alerted_girls); i++) {
                        if (other.alerted_girls[i] == id) {
                            already_added = true;
                            break;
                        }
                    }
                    // Add girl to boy's alert list
                    if (!already_added) {
                        array_push(other.alerted_girls, id);
                    }
                }
            }
        }


        //--------------------------------------------------
        // APPLY ALERT STATE TO STORED GIRLS
        //--------------------------------------------------
        for (var i = 0; i < array_length(alerted_girls); i++)
        {
            var girl = alerted_girls[i];

            if (instance_exists(girl))
            {
                girl.alerted = true;
            }
        }

        //--------------------------------------------------
        // LOVE BUILDUP
        //--------------------------------------------------
        sprite_index = sBoyHit;
        love_progress += 1;

        //--------------------------------------------------
        // CAPTURE COMPLETE
        //--------------------------------------------------
        if (love_progress >= love_required) {
            love_progress = love_required;
            captured = true;
            being_targeted = false;
        }
    } else {
		for (var i = 0; i < array_length(alerted_girls); i++) {
	        var girl = alerted_girls[i];
	        if (instance_exists(girl)) {
	            girl.alerted = false;
	        }
	    }
	}
}


//==================================================
// CAPTURED
//==================================================
if (captured) {

    //--------------------------------------------------
    // MOVE PLAYER TO LOVE LANE
    //--------------------------------------------------
    scr_set_lane(PLAYER_INDEX, LANE_SPACING);
    //--------------------------------------------------
    // CREATE FOLLOWER DATA
    //--------------------------------------------------
    var follower =
    {
        sprite : sSchoolBoy,
        x : x,
        y : y,
        hover_offset : random(1000)
    };

    //--------------------------------------------------
    // ADD TO PLAYER FOLLOWERS
    //--------------------------------------------------
    array_push(oPlayer.followers, follower);

    //--------------------------------------------------
    // CLEANUP ALERTED GIRLS
    //--------------------------------------------------
    for (var i = 0; i < array_length(alerted_girls); i++) {
        var girl = alerted_girls[i];

        if (instance_exists(girl)) {
            girl.alerted = false;
        }
    }
	
    //--------------------------------------------------
    // DESTROY ORIGINAL NPC
    //--------------------------------------------------
    instance_destroy();
}
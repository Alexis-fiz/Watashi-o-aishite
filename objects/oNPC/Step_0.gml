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
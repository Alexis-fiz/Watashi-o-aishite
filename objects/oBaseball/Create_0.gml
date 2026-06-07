/// oBaseball : Create
manager          = noone;
spin_speed       = 8;      // degrees per frame
approach_speed   = 2.5;    // pixels per frame, accelerates over time
scale_start      = 0.25;
scale_end        = 1.4;
travel_distance  = 220;    // room_height (360) - batter_y_offset (80) - start_y (60) ≈ 220
distance_traveled = 0;
curveball_drift  = 0.5;    // subtle lateral drift amplitude
base_radius      = 14;     // draw radius at scale 1.0

// Set initial scale so the ball starts small before first Step
image_xscale = scale_start;
image_yscale = scale_start;
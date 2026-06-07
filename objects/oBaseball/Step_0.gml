/// oBaseball : Step
approach_speed   += 0.04;   // accelerates toward batter for urgency
distance_traveled += approach_speed;

var progress      = clamp(distance_traveled / travel_distance, 0, 1);
image_xscale      = lerp(scale_start, scale_end, progress);
image_yscale      = image_xscale;
image_angle      += spin_speed;

y += approach_speed;
x += sin(distance_traveled * 0.06) * curveball_drift;
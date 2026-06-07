/// oCafeteriaStudent : Step
wobble_t += 8;  // walking cycle speed in degrees/frame
x += move_dir * spd;

// Subtle vertical bob while walking
y += sin(degtorad(wobble_t)) * 0.6;

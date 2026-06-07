/// oCafeteriaGirl : Create
manager     = noone;
velocity_x  = 0;
move_accel  = 0.7;      // acceleration per frame while holding direction
friction    = 0.82;     // velocity decay — gives the sliding-on-wet-floor feel
max_speed   = 4.0;

// Tilt: -100 = far left, +100 = far right, 0 = balanced
tilt        = 0;
tilt_vel    = 0;
tilt_spring = 0.022;    // spring constant pulling tilt back toward 0
tilt_damp   = 0.95;     // tilt velocity damping (air resistance on tray)

// Visual state driven by abs(tilt): 0=safe, 1=wobble, 2=critical
tilt_state  = 0;

// Random phase so floor drift feels different each round
drift_phase = random(360);

/// oCafeteriaGirl : Step

// Movement input — accelerate in held direction
if (keyboard_check(vk_left))  velocity_x -= move_accel;
if (keyboard_check(vk_right)) velocity_x += move_accel;

// Slippery floor: sinusoidal drift pushes the girl slowly left/right
drift_phase += 1.2;
var floor_push = sin(degtorad(drift_phase)) * 0.35;
velocity_x += floor_push;

velocity_x *= friction;
velocity_x  = clamp(velocity_x, -max_speed, max_speed);

x += velocity_x;
x  = clamp(x, 40, room_width - 40);

// Tilt physics — pendulum spring toward center
tilt_vel -= tilt * tilt_spring;      // spring force: pulls tilt back to 0
tilt_vel += velocity_x * 0.12;       // movement inertia: moving right tilts tray right
tilt_vel *= tilt_damp;               // air resistance

// Pressing a direction also directly counterbalances the tray
// (pressing left = lean left = counters rightward tilt, and vice versa)
tilt_vel -= keyboard_check(vk_left)  * 0.6;
tilt_vel += keyboard_check(vk_right) * 0.6;

tilt += tilt_vel;
tilt  = clamp(tilt, -110, 110);      // slightly past 100 so manager's fail check fires cleanly

// Update visual state
var abs_tilt = abs(tilt);
if      (abs_tilt < 33) tilt_state = 0;
else if (abs_tilt < 66) tilt_state = 1;
else                    tilt_state = 2;

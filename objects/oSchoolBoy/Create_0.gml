home_x = x;
wander_radius = 40;
move_speed = 1;
moving = true;
target_x = x;

wait_timer = irandom_range(20, 60);
wait_min = 20;
wait_max = 60;

love_progress = 0;
love_required = 100;
being_targeted = false;
captured = false;

alert_nearby = false;
alerted_girls = [];

facing = 1;
image_xscale = 1;

scr_set_lane(4, LANE_SPACING);
depth = -y;

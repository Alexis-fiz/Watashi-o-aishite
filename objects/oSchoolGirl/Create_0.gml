home_x = x;
moving = true;
target_x = x;

wait_timer = irandom_range(20, 60);
wait_min = 20;
wait_max = 60;
wander_radius = 350;
move_speed = 1.5;

alerted = false;

scr_set_lane(1, LANE_SPACING); 
depth = -y;

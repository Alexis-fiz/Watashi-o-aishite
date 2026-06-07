home_x = x;
moving = true;
target_x = x;

wait_timer = irandom_range(20, 60);
wait_min = 20;
wait_max = 60;
wander_radius = 350;
move_speed = 1.5;

alerted = false;
alert_target = noone;
alert_join_timer = -1;
joined = false;

// NEW: recovery system
alert_recover_timer = 0;

facing = 1;
image_xscale = 1;

scr_set_lane(1, LANE_SPACING);
depth = -y;

girl_beam = noone;

// initialize alert manager fields
scr_alert_manager_init(id);

// Serialization for save/restore
function girl_serialize() {
    return {
        object: object_index,
        x: x,
        y: y,
        home_x: home_x
    };
}

function girl_deserialize(_data) {
    x = _data.x;
    y = _data.y;
    home_x = _data.home_x;
    alert_recover_timer = 0;
}

serialize = girl_serialize;
deserialize = girl_deserialize;
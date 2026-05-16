// Execute the current state
current_state();

for (var i = 0; i < array_length(followers); i++) {
    var f = followers[i];
    var spacing = 110;
    var target_x =
        x - ((i + 1) * spacing * facing);
    var hover_speed = 0.003;
    var target_y =
        y + sin(current_time * hover_speed + i) * 35;
    f.x = lerp(f.x, target_x, 0.1);
    f.y = lerp(f.y, target_y, 0.08);

    followers[i] = f;
}

if (mouse_check_button_pressed(mb_left)) {
    var t = collision_point(mouse_x, mouse_y, oSchoolBoy, true, true);

    if (t != noone) {
        target = t;

        var beam = instance_create_layer(x, y, "FX", oBeam);
        beam.target = t;
        beam.owner = id;
        beam.travel_time = 60; // 1 second at 60fps
    }
}
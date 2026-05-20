holding_beam = mouse_check_button(mb_left);

// Execute the current state
current_state();

if (keyboard_check_pressed(vk_space)) {
    oEncounterController.saveWorldState();
	log(oEncounterController.world_snapshot);
    room_goto(rm_minigame);
}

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


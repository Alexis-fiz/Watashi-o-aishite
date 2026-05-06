if (!visible) {
    visible = is_player_near(x, y, show_radius);
} else {
    visible = is_player_near(x, y, hide_radius);
}

// Check if mouse is hovering this object
is_hovered = point_in_rectangle(
    mouse_x,
    mouse_y,
    bbox_left,
    bbox_top,
    bbox_right,
    bbox_bottom
);

if (is_hovered) {
    image_xscale = lerp(image_xscale, 1.1, 0.2);
    image_yscale = lerp(image_yscale, 1.1, 0.2);
    image_speed = 0;
    image_index = 0;

} else {
    image_xscale = lerp(image_xscale, 1.0, 0.2);
    image_yscale = lerp(image_yscale, 1.0, 0.2);
    image_speed = 1;
}

// Click behavior
if (is_hovered && mouse_check_button_pressed(mb_left)) {

    show_debug_message("Button clicked!");
	playerTransitionToRoom(TRANS_TYPE.SLIDE, room_floor2, 10, 10)
    // Your logic here
    // Example:
    // room_goto(rm_floor2);
}
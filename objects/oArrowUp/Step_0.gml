if (!visible) {
    visible = is_player_near(x, y, show_radius);
} else {
    visible = is_player_near(x, y, hide_radius);
}
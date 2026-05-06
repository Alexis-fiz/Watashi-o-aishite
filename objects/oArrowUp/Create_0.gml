show_radius = 600;
hide_radius = 820;


function is_player_near(_x, _y, _radius) {
    return point_distance(oPlayer.x, oPlayer.y, _x, _y) <= _radius;
}
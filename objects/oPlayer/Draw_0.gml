// Draw Event for player
draw_sprite(sShadow,0,x,y)
draw_self();

for (var i = 0; i < array_length(followers); i++) {
    var f = followers[i];
    draw_sprite_ext(
        f.sprite,
        0,
        f.x - (50 * facing),
        f.y,
        facing,
        1,
        0,
        c_white,
        0.6
    );
	draw_sprite(sShadow, 0, f.x - (50 * facing), f.y)
}
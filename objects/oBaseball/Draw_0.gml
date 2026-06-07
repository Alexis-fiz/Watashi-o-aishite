/// oBaseball : Draw
var r = base_radius * image_xscale;

// Ball body
draw_set_color(c_white);
draw_circle(x, y, r, false);

// Outline
draw_set_color(c_dkgray);
draw_circle(x, y, r, true);

// Spinning seam arcs (two 90-degree arcs on opposite sides, rotated by image_angle)
draw_set_color(c_red);
var seam_r  = r * 0.72;
var segments = max(4, floor(r));  // more segments when bigger for smoother arc
for (var arc = 0; arc < 2; arc++) {
    var base_a = image_angle + arc * 180;
    for (var i = 0; i < segments; i++) {
        var a1 = base_a + (i / segments) * 80;
        var a2 = base_a + ((i + 1) / segments) * 80;
        draw_line(
            x + lengthdir_x(seam_r, a1), y + lengthdir_y(seam_r, a1),
            x + lengthdir_x(seam_r, a2), y + lengthdir_y(seam_r, a2)
        );
    }
}

draw_set_color(c_white);
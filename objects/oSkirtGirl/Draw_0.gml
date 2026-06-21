/// oSkirtGirl : Draw
var _cx = x;
var _cy = y;

// --- Head ---
draw_set_color(make_color_rgb(255, 218, 185));
draw_ellipse(_cx - 14, _cy - 70, _cx + 14, _cy - 44, false);

// Hair (dark, covers top of head)
draw_set_color(make_color_rgb(40, 25, 20));
draw_ellipse(_cx - 14, _cy - 76, _cx + 14, _cy - 52, false);
// Side hair strands
draw_rectangle(_cx - 18, _cy - 66, _cx - 10, _cy - 42, false);
draw_rectangle(_cx + 10, _cy - 66, _cx + 18, _cy - 42, false);

// Eyes
draw_set_color(make_color_rgb(60, 40, 80));
draw_ellipse(_cx - 7, _cy - 62, _cx - 2, _cy - 56, false);
draw_ellipse(_cx + 2, _cy - 62, _cx + 7, _cy - 56, false);

// Blush
draw_set_color(make_color_rgb(255, 160, 160));
draw_set_alpha(0.5);
draw_ellipse(_cx - 12, _cy - 54, _cx - 5, _cy - 50, false);
draw_ellipse(_cx + 5,  _cy - 54, _cx + 12, _cy - 50, false);
draw_set_alpha(1);

// --- Neck ---
draw_set_color(make_color_rgb(255, 218, 185));
draw_rectangle(_cx - 5, _cy - 44, _cx + 5, _cy - 36, false);

// --- School uniform top (sailor/seifuku style, navy) ---
draw_set_color(make_color_rgb(28, 42, 110));
draw_rectangle(_cx - 18, _cy - 38, _cx + 18, _cy - 6, false);

// Collar (white V-collar)
draw_set_color(c_white);
draw_triangle(_cx,     _cy - 38, _cx - 12, _cy - 28, _cx + 12, _cy - 28, false);

// Collar stripe (red/maroon accent)
draw_set_color(make_color_rgb(160, 20, 40));
draw_line(_cx - 10, _cy - 30, _cx,      _cy - 20);
draw_line(_cx + 10, _cy - 30, _cx,      _cy - 20);

// Arms (skin)
draw_set_color(make_color_rgb(255, 218, 185));
draw_rectangle(_cx - 26, _cy - 38, _cx - 18, _cy - 10, false);
draw_rectangle(_cx + 18, _cy - 38, _cx + 26, _cy - 10, false);

// Sleeve ends (navy)
draw_set_color(make_color_rgb(28, 42, 110));
draw_rectangle(_cx - 26, _cy - 18, _cx - 18, _cy - 10, false);
draw_rectangle(_cx + 18, _cy - 18, _cx + 26, _cy - 10, false);

// --- Skirt (plaid — maroon base with thin stripes) ---
if (!peeked) {
    draw_set_color(make_color_rgb(160, 30, 50));
    draw_rectangle(_cx - 26, _cy - 6, _cx + 26, _cy + 38, false);
    // Plaid horizontal stripe
    draw_set_color(make_color_rgb(200, 60, 80));
    draw_rectangle(_cx - 26, _cy + 8,  _cx + 26, _cy + 11, false);
    draw_rectangle(_cx - 26, _cy + 22, _cx + 26, _cy + 25, false);
    // Plaid vertical stripes
    draw_set_color(make_color_rgb(200, 60, 80));
    draw_rectangle(_cx - 8,  _cy - 6,  _cx - 5,  _cy + 38, false);
    draw_rectangle(_cx + 5,  _cy - 6,  _cx + 8,  _cy + 38, false);
} else {
    // Skirt lifted — reveal shorts/bloomers underneath
    draw_set_color(make_color_rgb(160, 30, 50));
    // Lifted sides of skirt (angled up)
    draw_triangle(_cx - 26, _cy + 38, _cx - 44, _cy - 6, _cx - 26, _cy - 6, false);
    draw_triangle(_cx + 26, _cy + 38, _cx + 44, _cy - 6, _cx + 26, _cy - 6, false);
    // Bloomers/shorts
    draw_set_color(make_color_rgb(220, 200, 255));
    draw_rectangle(_cx - 20, _cy - 6, _cx + 20, _cy + 20, false);
    // Thighs
    draw_set_color(make_color_rgb(255, 218, 185));
    draw_rectangle(_cx - 18, _cy + 20, _cx + 18, _cy + 38, false);
}

// --- White knee socks ---
draw_set_color(c_white);
draw_rectangle(_cx - 16, _cy + 38, _cx - 4, _cy + 58, false);
draw_rectangle(_cx + 4,  _cy + 38, _cx + 16, _cy + 58, false);

// Sock cuff details
draw_set_color(make_color_rgb(220, 220, 220));
draw_rectangle(_cx - 16, _cy + 38, _cx - 4, _cy + 42, false);
draw_rectangle(_cx + 4,  _cy + 38, _cx + 16, _cy + 42, false);

// --- Shoes (dark brown/black loafers) ---
draw_set_color(make_color_rgb(35, 25, 20));
draw_rectangle(_cx - 18, _cy + 58, _cx - 2, _cy + 66, false);
draw_rectangle(_cx + 2,  _cy + 58, _cx + 18, _cy + 66, false);
// Shoe shine highlight
draw_set_color(make_color_rgb(80, 60, 50));
draw_rectangle(_cx - 16, _cy + 59, _cx - 8, _cy + 62, false);
draw_rectangle(_cx + 8,  _cy + 59, _cx + 16, _cy + 62, false);

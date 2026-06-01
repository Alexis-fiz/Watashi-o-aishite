draw_sprite(sShadow, 0, x, y);
draw_self();

// debug: wander range
draw_set_color(c_yellow);
draw_line(home_x - wander_radius, y, home_x + wander_radius, y);
draw_set_color(c_blue);
draw_circle(home_x, y, 3, false);
draw_set_color(c_red);
draw_circle(target_x, y, 3, false);
draw_set_color(c_green);
draw_line(x, y, target_x, y);

//==================================================
// CONTEST PROGRESS BAR (world-space, above head)
//==================================================
if (contest_active) {
	var pct   = clamp(contest_progress / contest_required, 0, 1);
	var bar_w = 64;
	var bar_h = 8;
	var bar_x = x - bar_w * 0.5;
	var bar_y = y - 270;
	var pad   = 2;

	// ── Label ────────────────────────────────────────────────
	draw_set_color(c_white);
	draw_set_halign(fa_center);
	draw_set_valign(fa_bottom);

	// ── Bar outline ──────────────────────────────────────────
	draw_set_color(c_black);
	draw_rectangle(bar_x - pad, bar_y - pad, bar_x + bar_w + pad, bar_y + bar_h + pad, false);

	// ── Bar background ───────────────────────────────────────
	draw_set_color(make_color_rgb(60, 20, 40));
	draw_rectangle(bar_x, bar_y, bar_x + bar_w, bar_y + bar_h, false);

	// ── Progress fill (pink) ─────────────────────────────────
	draw_set_color(make_color_rgb(255, 80, 170));
	draw_rectangle(bar_x, bar_y, bar_x + (bar_w * pct), bar_y + bar_h, false);

	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
	draw_set_color(c_white);
}
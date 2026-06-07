/// oRhythmChibi : Step
if (keyboard_check_pressed(vk_up)   || keyboard_check_pressed(ord("W"))) lane = max(0, lane - 1);
if (keyboard_check_pressed(vk_down) || keyboard_check_pressed(ord("S"))) lane = min(lane_count - 1, lane + 1);

y      += (lane_y[lane] - y) * 0.35;
squash  = max(0, squash - 0.12);

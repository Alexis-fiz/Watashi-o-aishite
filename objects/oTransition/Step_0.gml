/// @description Progress Transition

if (leading == OUT) {
	percent = min(1, percent + TRANSITION_SPEED);
	if (percent >= 1) { // if screen fully obscured
		oPlayer.x = global.targetX;
		oPlayer.y = global.targetY;
		oPlayer.direction = global.targetDirection;
		room_goto(global.targerRoom);
		leading = IN;
	}
} else {
	percent = max(0, percent - TRANSITION_SPEED);
	if (percent <= 0) { // if screen fully revealed
		oPlayer.state = PlayerStateFree;
		instance_destroy();
	}
}


if (leading == OUT) {
	percent = min(1, percent + TRANSITION_SPEED);
	if (percent >= 1) { 
		room_goto(global.targerRoom);
		leading = IN;
	}
} else {
	percent = max(0, percent - TRANSITION_SPEED);
	if (percent <= 0) { 
		instance_destroy();
	}
}


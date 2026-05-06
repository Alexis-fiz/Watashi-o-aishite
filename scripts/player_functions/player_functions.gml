function playerTransitionToRoom(_type, _targetRoom, _targetX, _targetY) {
	if (!instance_exists(oTransition)) {
		global.targerRoom = _targetRoom;
		global.targetX = _targetX;
		global.targetY = _targetY;
		global.targetDirection = oPlayer.direction;
		with (oPlayer) state = PlayerStateFree;
		roomTransition(_type);
	}
}

 function roomTransition(_type){
	if (!instance_exists(oTransition)) {
		with (instance_create_depth(0, 0, -9999, oTransition)) {
			type = _type;
		}
	} else show_debug_message("Trying to transition while transitioln is happening!");
}
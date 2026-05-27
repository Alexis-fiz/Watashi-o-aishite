function playerTransitionToRoom(_type, _targetRoom) {
    if (!instance_exists(oTransition))     {
        global.targetRoom = _targetRoom;
        global.player_snapshot = oPlayer.serialize();
        startTransition(_type);
    }
}

 function startTransition(_type){
	if (!instance_exists(oTransition)) {
		with (instance_create_depth(0, 0, -9999, oTransition)) {
			type = _type;
		}
	} else show_debug_message("Trying to transition while transitioln is happening!");
}
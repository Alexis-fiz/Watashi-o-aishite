if (keyboard_check_pressed(ord("O"))) {
    global.scene_mode = "normal";
    oEncounterController.saveWorldState();
    room_goto(oEncounterController.return_room);
	oEncounterController.return_room = -1;
}
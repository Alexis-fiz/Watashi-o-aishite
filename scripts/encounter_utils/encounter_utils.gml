function SaveWorldState() {
    world_snapshot = [];
	return_room = room;
    with (oSerializable) {
        var data = Serialize();
        array_push(oEncounterController.world_snapshot, data);
    }
}
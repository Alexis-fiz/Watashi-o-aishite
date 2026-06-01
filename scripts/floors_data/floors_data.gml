function initializeFloors() {
    global.floor_defs = {
        school_floor1 : {
            room : rm_school_floor1,
            player_spawn : {
                x : 1750,
                y : 0
            },
            boys : [
                {
                    guid : "boy_001",
                    x : 1950,
                    y : 0,
                    object : oSchoolBoy
                },
                {
                    guid : "boy_002",
                    x : 2250,
                    y : 0,
                    object : oSchoolBoy
                }
            ],
            girls : [
                {
                    guid : "girl_001",
                    x : 2350,
                    y : 0,
                    object : oSchoolGirl
                },
				{
                    guid : "girl_001",
                    x : 2450,
                    y : 0,
                    object : oSchoolGirl
                }
            ]
        }
    };
}

function initializeRuntimeState() {
    global.floor_runtime = {
        school_floor1 : {
            removed : [],
            modified : {}
        }
    };
}
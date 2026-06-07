#macro LANE_SPACING 46
#macro PLAYER_SPACING 52
#macro PLAYER_INDEX 2

#macro RESOLUTION_WIDTH 1280
#macro RESOLUTION_HEIGHT 720

#macro RESOLUTION_WIDTH_SMALL 640
#macro RESOLUTION_HEIGHT_SMALL 360

#macro TRANSITION_SPEED 0.05
#macro OUT 0
#macro IN 1


// Capture / Accumulation
#macro LOVE_REQUIRED_DEFAULT 180

// Contest / Click-Spam
#macro CONTEST_CLICK_DAMAGE  15
#macro CONTEST_REQUIRED      100
#macro CONTEST_DRAIN_RATE    0.875  // progress lost per step; tune to adjust difficulty

// NPC Timing
#macro NPC_GIRL_JOIN_DELAY   90     // Frames before girl joins contest
#macro NPC_ALERT_RECOVER_TIME 60    // Frames for girl to recover after contest

// Beam Visual
#macro BEAM_TRAVEL_TIME_MS        200    // Milliseconds for beam to reach target
#macro BEAM_PLAYER_OFFSET_X       10     // X offset from player center for eye position
#macro BEAM_PLAYER_OFFSET_Y       235    // Y offset from player center for eye position
#macro BEAM_GIRL_EYE_OFFSET_X     18     // X offset from girl center for eye position
#macro BEAM_GIRL_EYE_OFFSET_Y     235    // Y offset from girl center for eye position
#macro BEAM_GIRL_TARGET_OFFSET_X  20     // X offset from boy center for beam target
#macro BEAM_GIRL_TARGET_OFFSET_Y  234    // Y offset from boy center for beam target

// Follower
#macro FOLLOWER_MAX_COUNT    5      // Maximum followers player can carry
#macro FOLLOWER_SPACING      110    // Distance between followers behind player
#macro FOLLOWER_HOVER_HEIGHT 35     // Bobbing animation height

// Player State
#macro PLAYER_AIM_FREEZE_FRAMES 50  // Frames to pause targeted boy during aiming

enum TRANS_TYPE {
	SLIDE,
	FADE,
	PUSH,
	STAR,
	WIPE
}

// Minigame result display duration (frame-counted RESOLVE phase)
#macro MINIGAME_RESOLVE_FRAMES 300  // 5 seconds @ 60fps
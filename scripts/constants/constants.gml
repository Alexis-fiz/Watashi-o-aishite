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
#macro CONTEST_TIME_LIMIT    180  // kept for init compat; logic now uses drain
#macro CONTEST_DRAIN_RATE    0.875  // progress lost per step; tune to adjust difficulty

enum TRANS_TYPE {
	SLIDE,
	FADE,
	PUSH,
	STAR,
	WIPE
}
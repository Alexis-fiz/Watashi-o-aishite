// Inherit the parent event
event_inherited();

if (being_targeted) {
    if (instance_exists(oPlayer) && oPlayer.holding_beam) {
        love_progress += 1; // Adjust rate as needed
        log(love_progress, captured);
        if (love_progress >= love_required) {
            love_progress = love_required; // Cap it
            captured = true;
            being_targeted = false; // Stop targeting once captured
            // Handle capture logic here if needed
        }
    }
}


function playerStateBeam(){
    // Create a beam object from player to the target
    if (instance_exists(target)) {
        var beam = instance_create_layer(x, y, "Instances", oBeam);
        beam.source_x = x;
        beam.source_y = y;
        beam.target_x = target.x;
        beam.target_y = target.y;
        beam.life = 15;
    }
    
    // Return to free state
    current_state = PlayerStateFree;
    target = noone;
}
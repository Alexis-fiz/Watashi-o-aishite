function PlayerStateLoveAttack() {
    // Shoot a beam towards the target
    if (instance_exists(target)) {
        var beam = instance_create_layer(x, y, "Instances", oBeam);
        beam.direction = point_direction(x, y, target.x, target.y);
        beam.speed = 10; // Adjust speed as needed
        // Optionally, set other properties like damage, etc.
    }
    
    // After shooting, go back to free state
    current_state = PlayerStateFree;
    target = noone;
}
/// Collision Event with boy
// When the beam hits a boy, alert nearby girls to counter-attack

if (other.object_index == oSchoolBoy || object_is_ancestor(other.object_index, oSchoolBoy)) {
    // Broadcast to all girls within a radius
    var alert_radius = 150;
    
    with (oSchoolGirl_1) {
        if (point_distance(x, y, other.x, other.y) < alert_radius) {
            event_user(0);
        }
    }
    
    with (oSchoolGirl_2) {
        if (point_distance(x, y, other.x, other.y) < alert_radius) {
            event_user(0);
        }
    }
}

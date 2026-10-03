image_speed = 0

range = 5
function activate() {
    image_index++;
    
    var hits = []
    array_push(hits, search_direction(self, 0, obj_guard, 1, range))
    array_push(hits, search_direction(self, 90, obj_guard, 1, range))
    array_push(hits, search_direction(self, 180, obj_guard, 1, range))
    array_push(hits, search_direction(self, 270, obj_guard, 1, range))

    show_debug_message(hits)
    array_foreach(hits, function (hit, index) {
        if (hit != noone) {
            hit.walk_to_location(x, y)
            hit.target_pebble = id;
        }
    })
}
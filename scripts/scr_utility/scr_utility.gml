/// @function		scr_front()
/// @description	Computes the maximum depth that an object can be placed at while still being in front of all of them
function scr_front(){

	dummy_return_val = -1;
	with(all) {
		if (id != other.id) {
			if (depth < other.dummy_return_val) {
				other.dummy_return_val = depth;	
			}
		}
	};
	return dummy_return_val - 1;
};

function search_direction(start_obj, dir, target_obj, distance = 1, max_dist = 100, recurse = true) {
    with start_obj {
            var search_x = x + lengthdir_x(distance*GRID_SIZE, dir)
            var search_y = y + lengthdir_y(distance*GRID_SIZE, dir)
            
            if (search_x > room_width || search_x < 0 || search_y > room_height || search_y < 0) {
                return noone;
            }
            
            if (place_meeting(search_x, search_y, obj_wall)) {
                return noone;
            }
            
            var hit = instance_position(search_x, search_y, obj_guard)
            if (hit != noone) return hit;
            
            if (!recurse || distance == max_dist) return noone;
            
            return search_direction(start_obj, dir, target_obj, distance+1, max_dist, recurse);
    }
}
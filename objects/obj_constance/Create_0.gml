move_speed = 1
spell_index = SPELL.DROP_PEBBLE

if array_length(global.spell_dictionary) > 0 {
    current_spell = global.spell_dictionary[spell_index] 
} else { 
    current_spell = noone;
} 



/// recursive search for any object in faced direction!
function search_forward(target_obj, distance = 1, recurse = true) {
    var search_x = x + lengthdir_x(distance*GRID_SIZE, direction)
    var search_y = y + lengthdir_y(distance*GRID_SIZE, direction)
    
    if (search_x > room_width || search_x < 0 || search_y > room_height || search_y < 0) {
        return noone;
    }
    
    if (place_meeting(search_x, search_y, obj_wall)) {
        return noone;
    }
    
    var hit = instance_position(search_x, search_y, target_obj)
    if (hit != noone) return hit; 
    
    if (!recurse) return noone;
    
    return search_forward(target_obj, distance+1, recurse)
}

// This is a workaround for an issue which would cause the player to always place
// a pebble at the start of the level.
grace_period = false;
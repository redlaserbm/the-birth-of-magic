move_speed = 1
spell_index = SPELL.DROP_PEBBLE
current_spell = global.spell_dictionary[spell_index]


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
        
    
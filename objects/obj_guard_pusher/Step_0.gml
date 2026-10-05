if (!instance_exists(target)) {
    instance_destroy()
    return
}
target.x = x
target.y = y
target.being_pushed = true

//check and manage collisions

var projected_x = x + lengthdir_x(speed, direction)
var projected_y = y + lengthdir_y(speed, direction)

with target {
    var wall = instance_position(projected_x, projected_y, [obj_wall, obj_guard])
    if (wall != noone && ((wall.object_index == obj_guard && wall.id != id) || (wall.object_index != obj_guard))) {
        speed = 0
        show_debug_message("pushed guard hit a wall!")
        x = wall.x + lengthdir_x(GRID_SIZE, other.direction + 180) // centered vs edge origin
        y = wall.y + lengthdir_y(GRID_SIZE, other.direction + 180)
        being_pushed = false
        audio_play_sound(sfx_guard_hits_wall,1, false)
        instance_destroy(other)
        if (place_meeting(x, y, obj_impassable)) {
            falling_to_death = true;
            audio_play_sound(sfx_guard_falling,1,false);
        }
    }
}


// If the guard sees constance to their left or right, change direction so that the guard now faces constance
if (debug) {
    show_debug_message("Guard's left: ")
    show_debug_message(
        "(" + 
        string(x + cos(direction+90)*GRID_SIZE) + 
        "," + 
        string(y + sin(direction+90)*GRID_SIZE) +
        ")"
    );
    
    show_debug_message("Guard's right: ")
    show_debug_message(
        "(" + 
        string(x + cos(direction-90)*GRID_SIZE) + 
        "," + 
        string(y + sin(direction-90)*GRID_SIZE) +
        ")"
    );
    
    show_debug_message("Guard's current direction: " + string(direction));
}

var _on_the_left = position_meeting(
    x + cos((direction + 90)*pi/180)*GRID_SIZE, 
    y - sin((direction + 90)*pi/180)*GRID_SIZE, 
    obj_constance
);

var _on_the_right = position_meeting(
    x + cos((direction - 90)*pi/180)*GRID_SIZE, 
    y - sin((direction - 90)*pi/180)*GRID_SIZE,
    obj_constance
);

// Allowing the guard to change directions while in motion may 
// cause them to go off the grid
if (speed == 0) {
    if (_on_the_left) {
        timer_left += 1;
    } else {
        timer_left = 0;
    }
   
    if (_on_the_right) { 
        timer_right += 1;
    } else { 
        timer_right = 0;
    } 
   
    if (timer_right > 3) { 
        direction = direction - 90;
    }
   
    if (timer_left > 3) {
        direction = direction + 90;
    }
}


// Check if Constance is *in front* of the guard.
// If Constance is in front of the guard (up to two squares away), attack them!
var _in_front_1 = position_meeting(
    x + lengthdir_x(GRID_SIZE, direction), 
    y + lengthdir_y(GRID_SIZE, direction),
    [obj_constance, obj_guard]
) && !position_meeting(
    x + lengthdir_x(GRID_SIZE, direction), 
    y + lengthdir_y(GRID_SIZE, direction),
    [obj_wall]
);

var _in_front_2 = position_meeting(
    x + lengthdir_x(2*GRID_SIZE, direction), 
    y + lengthdir_y(2*GRID_SIZE, direction),
   [obj_constance, obj_guard]
) && !position_meeting(
    x + lengthdir_x(GRID_SIZE, direction), 
    y + lengthdir_y(GRID_SIZE, direction),
    [obj_wall]
);

if ((_in_front_1 || _in_front_2) && !falling_to_death && alarm[0]==-1) {
    alarm[0] = 2;
}


// GUARDS DIE IF THEY ARE HIT BY A SWORD
var _collided_sword = instance_position(x, y, obj_sword) 
if (_collided_sword != noone && _collided_sword.owner_id != id && alarm[1]==-1) {
    alarm[1] = 3;
}



// This *probably* doesn't need to be fudged in any way
if(((x != target_x) || (y != target_y)) && walking) {
    direction = point_direction(x, y, target_x, target_y) 
    speed = move_speed;
} else {
    speed = 0;
    walking = false;
}

// check collisions:
var projected_position_x = x + lengthdir_x(speed + GRID_SIZE/2.1, direction)
var px = projected_position_x // shorthand lol
var projected_position_y = y + lengthdir_y(speed + GRID_SIZE/2.1, direction)
var py = projected_position_y // also saves to instance for function scoping

if (walking) {
    x += 10000;
    for (var i = 0; i < array_length(UNWALKABLE_TERRAIN); i++) {
        var terr_obj = UNWALKABLE_TERRAIN[i]
        var collision = instance_position(px, py, terr_obj)
        if ((collision != noone && collision.id != id) && (collision.object_index != obj_pebble || (collision.object_index == obj_pebble && collision.id == target_pebble))) {
            show_debug_message($"Collided with {collision.object_index}")
            speed = 0 
            walking = false;
            target_pebble = noone;
            
            var new_x = collision.x - lengthdir_x(GRID_SIZE, direction)
            var new_y = collision.y - lengthdir_y(GRID_SIZE, direction)
            
            //clamp to axis to prevent unintended movement 
            if (direction == 90 || direction == 270) {
                y = new_y
            } else {
                x = new_x
            }
            break;
        }
    }
    x -= 10000; // safeguard self-collision
    if (x > room_width) {
        x -= 10000;
    }
    if (x < 0) {
        x += 10000;
    }
}



//if (keyboard_check_pressed(ord("C")) && global.debug) { // walk forward macro
    //walk_to_location(x + lengthdir_x(GRID_SIZE, direction), y + lengthdir_y(GRID_SIZE, direction))
//}


// Draw the correct idle sprite depending on which direction the guard is facing in
image_index = floor(direction/90);

timer += 1;
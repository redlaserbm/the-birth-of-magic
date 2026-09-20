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
    x + cos(direction*pi/180)*GRID_SIZE, 
    y - sin(direction*pi/180)*GRID_SIZE,
    [obj_constance, obj_guard]
);

var _in_front_2 = position_meeting(
    x + 2*cos(direction*pi/180)*GRID_SIZE, 
    y - 2*sin(direction*pi/180)*GRID_SIZE,
   [obj_constance, obj_guard]
);

if (_in_front_1 || _in_front_2) {
    if (instance_number(obj_sword) < 1) {
        instance_create_depth(
            x + 1.5*cos(direction*pi/180)*GRID_SIZE,
            y - 1.5*sin(direction*pi/180)*GRID_SIZE, 
            depth, 
            obj_sword,
            {init_direction: direction}
        );
    }
    
}


// GUARDS DIE IF THEY ARE HIT BY A SWORD
if (place_meeting(x,y,obj_sword)) {
    instance_destroy(self);
    audio_play_sound(sfx_hit_by_sword, 1, false);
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
var projected_position_x = x + lengthdir_x(speed, direction)
px = projected_position_x // shorthand lol
var projected_position_y = y + lengthdir_y(speed, direction)
py = projected_position_y // also saves to instance for function scoping

if (walking) {
    array_foreach(UNWALKABLE_TERRAIN, function collide(terr_obj, index) {
        var collision = instance_position(px, py, terr_obj)
        if (collision != noone) {
            if (collision.id == id) return;
            speed = -1 
            walking = false;
            x = collision.x - lengthdir_x(GRID_SIZE, direction)
            y = collision.y - lengthdir_y(GRID_SIZE, direction)
        }
    })
}


if (keyboard_check_pressed(ord("C")) && global.debug) { // walk forward macro
    walk_to_location(x + lengthdir_x(GRID_SIZE, direction), y + lengthdir_y(GRID_SIZE, direction))
}


// Draw the correct idle sprite depending on which direction the guard is facing in
image_index = floor(direction/90);

timer += 1;
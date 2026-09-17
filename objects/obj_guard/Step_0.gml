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
    obj_constance
);

var _in_front_2 = position_meeting(
    x + 2*cos(direction*pi/180)*GRID_SIZE, 
    y - 2*sin(direction*pi/180)*GRID_SIZE,
    obj_constance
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

var _walk_forward = keyboard_check_pressed(ord("C"));

if (_walk_forward) {
    // Round to the nearest eights place (8, 16, 24, etc) 
    target_x = (GRID_SIZE/2)*round((2/GRID_SIZE)*(x + cos(direction*pi/180)*GRID_SIZE));
    target_y = (GRID_SIZE/2)*round((2/GRID_SIZE)*(y - sin(direction*pi/180)*GRID_SIZE));
    _walk_forward = false;
}

// This *probably* doesn't need to be fudged in any way
if((x != target_x) || (y != target_y)) {
    speed = move_speed;
} else {
    speed = 0;
}

// Draw the correct idle sprite depending on which direction the guard is facing in
image_index = floor(direction/90);

timer += 1;
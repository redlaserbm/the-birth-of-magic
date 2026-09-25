direction = 270;
timer = 0;

// For simulating how long the player has persisted on the left or right of the guard.
timer_left = 0;
timer_right = 0;

move_speed = 1;

debug = false;

target_x = x;
target_y = y;
walking = false;


subimg = 0;

UNWALKABLE_TERRAIN = [obj_impassable, obj_guard, obj_pebble]
target_pebble = noone;

// Flags

being_pushed = false;

falling_to_death = false;
falling_timer = 0;

function walk_to_location(_x, _y) {
    show_debug_message($"guard walking from {x}, {y} to {_x}, {_y}")
    if (_x != x && _y != y) return; 
    walking = true
    target_x = _x
    target_y = _y
    show_debug_message($"target changed to {target_x}, {target_y}, walking = {walking}")
}

current_sword = noone